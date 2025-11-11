document.addEventListener('DOMContentLoaded', function() {
    // Add event listener to close button
    const closeButton = document.getElementById('closeButton');
    
    if (closeButton) {
        closeButton.addEventListener('click', function() {
            // Trigger MTA event to close the browser
            if (typeof mta !== 'undefined' && mta.triggerEvent) {
                mta.triggerEvent('closeBrowser');
            } else {
                // Fallback for testing in regular browsers
                alert('Close button clicked! In MTA this would close the browser window.');
            }
        });
    }
    
    console.log('Simple Browser loaded successfully');
});

// Function to handle closing the browser from MTA
function closeBrowser() {
    if (typeof mta !== 'undefined' && mta.triggerEvent) {
        mta.triggerEvent('closeBrowser');
    }
}