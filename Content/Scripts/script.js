// Football Shop - JavaScript Functions

// Document ready function
$(document).ready(function() {
    // Initialize tooltips
    $('[data-toggle="tooltip"]').tooltip();
    
    // Initialize popovers
    $('[data-toggle="popover"]').popover();
    
    // Smooth scrolling for anchor links
    $('a[href^="#"]').on('click', function(event) {
        var target = $(this.getAttribute('href'));
        if (target.length) {
            event.preventDefault();
            $('html, body').stop().animate({
                scrollTop: target.offset().top - 50
            }, 1000);
        }
    });
    
    // Auto-hide alerts after 5 seconds
    setTimeout(function() {
        $('.alert').fadeOut('slow');
    }, 5000);
});

// Cart functionality
function addToCart(productId) {
    // Show loading state
    showLoading();
    
    // AJAX call to add to cart
    $.ajax({
        type: 'POST',
        url: 'Cart.aspx/AddToCart',
        data: JSON.stringify({ productId: productId }),
        contentType: 'application/json; charset=utf-8',
        dataType: 'json',
        success: function(response) {
            hideLoading();
            if (response.d.success) {
                showNotification('Đã thêm sản phẩm vào giỏ hàng!', 'success');
                updateCartCount(response.d.cartCount);
            } else {
                showNotification(response.d.message, 'error');
            }
        },
        error: function(xhr, status, error) {
            hideLoading();
            showNotification('Lỗi khi thêm vào giỏ hàng: ' + error, 'error');
        }
    });
}

// Update cart count in header
function updateCartCount(count) {
    $('#lnkCart').text('Giỏ hàng (' + count + ')');
}

// Show loading spinner
function showLoading() {
    if (!$('#loadingOverlay').length) {
        $('body').append('<div id="loadingOverlay" style="position:fixed;top:0;left:0;width:100%;height:100%;background:rgba(0,0,0,0.5);z-index:9999;display:flex;align-items:center;justify-content:center;"><div class="spinner-border text-light" role="status"><span class="sr-only">Loading...</span></div></div>');
    }
    $('#loadingOverlay').show();
}

// Hide loading spinner
function hideLoading() {
    $('#loadingOverlay').hide();
}

// Show notification
function showNotification(message, type) {
    var alertClass = 'alert-info';
    if (type === 'success') {
        alertClass = 'alert-success';
    } else if (type === 'error') {
        alertClass = 'alert-danger';
    } else if (type === 'warning') {
        alertClass = 'alert-warning';
    }
    
    var notification = '<div class="alert ' + alertClass + ' alert-dismissible fade show" role="alert">' +
                      message +
                      '<button type="button" class="close" data-dismiss="alert" aria-label="Close">' +
                      '<span aria-hidden="true">&times;</span>' +
                      '</button>' +
                      '</div>';
    
    // Add notification to top of main content
    $('.main-content').prepend(notification);
    
    // Auto-hide after 5 seconds
    setTimeout(function() {
        $('.alert').first().fadeOut('slow', function() {
            $(this).remove();
        });
    }, 5000);
}

// Search functionality
function performSearch() {
    var keyword = $('#txtSearch').val().trim();
    if (keyword.length < 2) {
        showNotification('Vui lòng nhập ít nhất 2 ký tự để tìm kiếm', 'warning');
        return;
    }
    
    // Redirect to search results page or perform AJAX search
    window.location.href = 'Search.aspx?q=' + encodeURIComponent(keyword);
}

// Product image preview
function previewImage(input) {
    if (input.files && input.files[0]) {
        var reader = new FileReader();
        
        reader.onload = function(e) {
            $('#imagePreview').attr('src', e.target.result);
            $('#imagePreview').show();
        };
        
        reader.readAsDataURL(input.files[0]);
    }
}

// Confirm delete action
function confirmDelete(itemName) {
    return confirm('Bạn có chắc chắn muốn xóa "' + itemName + '" không?');
}

// Format currency
function formatCurrency(amount) {
    return new Intl.NumberFormat('vi-VN', {
        style: 'currency',
        currency: 'VND'
    }).format(amount);
}

// Validate form
function validateForm(formId) {
    var isValid = true;
    $('#' + formId + ' .required').each(function() {
        if ($(this).val().trim() === '') {
            $(this).addClass('is-invalid');
            isValid = false;
        } else {
            $(this).removeClass('is-invalid');
        }
    });
    
    // Validate email format
    $('#' + formId + ' .email').each(function() {
        var email = $(this).val().trim();
        var emailRegex = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
        if (email !== '' && !emailRegex.test(email)) {
            $(this).addClass('is-invalid');
            isValid = false;
        }
    });
    
    // Validate phone number
    $('#' + formId + ' .phone').each(function() {
        var phone = $(this).val().trim();
        var phoneRegex = /^[0-9]{10,11}$/;
        if (phone !== '' && !phoneRegex.test(phone)) {
            $(this).addClass('is-invalid');
            isValid = false;
        }
    });
    
    return isValid;
}

// Password strength checker
function checkPasswordStrength(password) {
    var strength = 0;
    
    if (password.length >= 8) strength++;
    if (password.match(/[a-z]+/)) strength++;
    if (password.match(/[A-Z]+/)) strength++;
    if (password.match(/[0-9]+/)) strength++;
    if (password.match(/[$@#&!]+/)) strength++;
    
    var strengthText = '';
    var strengthClass = '';
    
    switch(strength) {
        case 0:
        case 1:
            strengthText = 'Yếu';
            strengthClass = 'text-danger';
            break;
        case 2:
        case 3:
            strengthText = 'Trung bình';
            strengthClass = 'text-warning';
            break;
        case 4:
        case 5:
            strengthText = 'Mạnh';
            strengthClass = 'text-success';
            break;
    }
    
    $('#passwordStrength').removeClass('text-danger text-warning text-success')
                          .addClass(strengthClass)
                          .text(strengthText);
}

// Quantity selector
function updateQuantity(productId, change) {
    var input = $('#quantity_' + productId);
    var currentValue = parseInt(input.val()) || 1;
    var newValue = currentValue + change;
    
    if (newValue >= 1 && newValue <= 99) {
        input.val(newValue);
        updateCartItemTotal(productId, newValue);
    }
}

function updateCartItemTotal(productId, quantity) {
    var price = parseFloat($('#price_' + productId).data('price'));
    var total = price * quantity;
    $('#total_' + productId).text(formatCurrency(total));
    updateCartGrandTotal();
}

function updateCartGrandTotal() {
    var grandTotal = 0;
    $('.cart-item-total').each(function() {
        var totalText = $(this).text().replace(/[^\d]/g, '');
        grandTotal += parseFloat(totalText);
    });
    $('#grandTotal').text(formatCurrency(grandTotal));
}

// Product filter functionality
function filterProducts() {
    var categoryId = $('#categoryFilter').val();
    var minPrice = $('#minPrice').val();
    var maxPrice = $('#maxPrice').val();
    var sortBy = $('#sortBy').val();
    
    // Build query string
    var queryString = '';
    if (categoryId) queryString += '&category=' + categoryId;
    if (minPrice) queryString += '&minPrice=' + minPrice;
    if (maxPrice) queryString += '&maxPrice=' + maxPrice;
    if (sortBy) queryString += '&sort=' + sortBy;
    
    // Redirect with filters
    window.location.href = 'Products.aspx?' + queryString.substring(1);
}

// Image gallery for product detail
function changeMainImage(imageSrc) {
    $('#mainImage').attr('src', imageSrc);
}

// Print order functionality
function printOrder(orderId) {
    var printContents = $('#order_' + orderId).html();
    var originalContents = document.body.innerHTML;
    
    document.body.innerHTML = printContents;
    window.print();
    document.body.innerHTML = originalContents;
}

// Export to Excel functionality
function exportToExcel(tableId, fileName) {
    var table = document.getElementById(tableId);
    var rows = table.getElementsByTagName('tr');
    var csv = [];
    
    for (var i = 0; i < rows.length; i++) {
        var row = [], cols = rows[i].querySelectorAll('td, th');
        
        for (var j = 0; j < cols.length; j++) {
            var data = cols[j].innerText.replace(/(\r\n|\n|\r)/gm, '').replace(/"/g, '""');
            row.push('"' + data + '"');
        }
        csv.push(row.join(','));
    }
    
    var csvFile = new Blob([csv.join('\n')], {type: 'text/csv'});
    var downloadLink = document.createElement('a');
    downloadLink.download = fileName + '.csv';
    downloadLink.href = window.URL.createObjectURL(csvFile);
    downloadLink.style.display = 'none';
    document.body.appendChild(downloadLink);
    downloadLink.click();
    document.body.removeChild(downloadLink);
}

// Keyboard shortcuts
$(document).keydown(function(e) {
    // Ctrl + K for search focus
    if (e.ctrlKey && e.keyCode === 75) {
        e.preventDefault();
        $('#txtSearch').focus();
    }
    
    // Escape to close modals
    if (e.keyCode === 27) {
        $('.modal').modal('hide');
    }
});

// Lazy loading for images
function lazyLoadImages() {
    var images = document.querySelectorAll('img[data-src]');
    var imageObserver = new IntersectionObserver(function(entries, observer) {
        entries.forEach(function(entry) {
            if (entry.isIntersecting) {
                var image = entry.target;
                image.src = image.dataset.src;
                image.removeAttribute('data-src');
                imageObserver.unobserve(image);
            }
        });
    });
    
    images.forEach(function(image) {
        imageObserver.observe(image);
    });
}

// Initialize lazy loading
$(document).ready(function() {
    lazyLoadImages();
});
