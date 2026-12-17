Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527727;
	b=kjXOB7MzObQIxB4YP3c7AqxTKtymVYZmyxNknlpUY05gq8sKM1UVYgN8y+2OZbJ1HNkR
	 kPy0gOuvYFAlH+EkLDHa/+NVgVh/RsqqGx9bboLW+TmV9GE7Q/yMK5HnDZdP2Ce+8Sq1r
	 PPq1ag4kb4HztTpdCtBTllhqyvoJrebcMQUfe8hXyj09Rl0kumPW3DakM5+zxdYeJuxmL
	 yamW9YFoRBt2HpUoQd/23TKQmvIm8GF8OWLORp5yvOWpJNbm8kXY1LuqE0C0LmcICMzOE
	 sUHQtYs6LsGXlnP0mPFcLBvAjl+lmTO02OBwcffLq7M+U7sVIhN1YjvZYljVZULVGPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527727;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=q11iXC5/O7D4Zzy5MUrmuAXtpJjyTOe+sIeaQi/p+5Q=;
	b=M3WuNRCnZtqNEOlEl5vAbN2uACT9l6rl3YvehPLFonaPVivyzzX6H1F53k2cmxP8sODD
	 rSGtaddDY0ucmTxRbtO4mUs0gmBEL03qwxgGRTqnnbhitXm3OfUQdhtPW6yViJCttYaR9
	 C8OMHj64wnrLsTZEmHv6gLkjlrd5jlqwSgkrUx0fPkhemJYXEadudkgUj0bqNJcSd9y8z
	 cAxPFRULAeTWpG3moxisH8dqhHyI75UsZRi2q8jRp5BHonvYMklEDQyQU86YL0qWIe6FZ
	 eDt6cxbIoFoqe+SEaLukuEbUFDziGrinzzqWyKFGWkfU4Y9mnUoS9rOJmM+L1M+cOgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P66FQJDP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58798606A32D;
	Thu, 17 Dec 2026 17:15:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P66FQJDP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3AE2B1F000D9;
	Thu, 17 Dec 2026 17:15:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527727;
	bh=q11iXC5/O7D4Zzy5MUrmuAXtpJjyTOe+sIeaQi/p+5Q=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=P66FQJDPj4SaLSnSICJsbxCSK/6eF9kjv9eC4PqNBQd2rVvI1ymZw3nlW7XkR+14K
	 MfAsBFwel5M8kBWOux2YVf/itAHA8K5XE2vdElMdzseVO82XB5ybqK5PWqnNwagLiS
	 jvdRpoU0X2W7W2RADNS2hfKZ2NhRJZivVpx2YNyDIZd+xx7P/T4CZqro5atMnzHYDq
	 XP3YIgNnqb+j9bphIsqF/aV3HfHCf/mC6c/b1zAdO26TNDfVVjC1fhCsoBX6CpKZNO
	 auZS9uub9W+h+tkepEonaMisvAMwBnAHRQixrrQb45VhaFMPGZI4TiU5qWBK3uimdn
	 XiVqJykZeu8NA==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Elliot Tester <elliotctester@gmail.com>,
	Marko Friedemann <mfr@bmx-chemnitz.de>,
	Oliver Schwartz <Oliver.Schwartz@gmx.de>,
	Steven Toth <steve@toth.demon.co.uk>,
	Franz Lehner <franz@caos.at>,
	Ivan Hawkes <blackhawk@ivanhawkes.com>,
	Dominic Cerquetti <binary1230@yahoo.com>,
	Adam Buchbinder <adam.buchbinder@gmail.com>,
	Jan Kratochvil <honza@jikos.cz>,
	Christoph Fritz <chf.fritz@googlemail.com>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 1/5] Input: xpad - flush presence work on xpad360w_start_input() failure
Date: Thu, 17 Dec 2026 17:14:42 +0000
Message-ID: <20261217171512.3330867-2-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217171512.3330867-1-lee@kernel.org>
References: <20261217171512.3330867-1-lee@kernel.org>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

xpad360w_start_input() submits xpad->irq_in before sending the presence
inquiry.  If an incoming packet updates xpad->pad_present and schedules
xpad->work before xpad_inquiry_pad_presence() fails, the error path
kills the URB without waiting for xpad->work, allowing
xpad_presence_work() to run after xpad_probe() frees xpad or leaving
any input device registered by the worker torn down improperly.

Flush xpad->work synchronously after killing xpad->irq_in on error so
xpad->pad_present stays synchronised with xpad->input_created during
xpad_resume() failures (matching xpad360w_stop_input()), and run
xpad_deinit_input() and xpad_stop_output() on probe failure in case
xpad_presence_work() created the input device.

Fixes: 09c8b00ae3e1 ("Input: xpad - handle "present" and "gone" correctly")
Closes: https://sashiko.dev/#/bug/linux-0c0def42-a340-45bb-860d-c99ba757f43b
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Use flush_work() instead of cancel_work_sync() on
   xpad360w_start_input() failure

 drivers/input/joystick/xpad.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 969f6b5224e8..13a584893c5e 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1881,6 +1881,7 @@ static int xpad360w_start_input(struct usb_xpad *xpad)
 	error = xpad_inquiry_pad_presence(xpad);
 	if (error) {
 		usb_kill_urb(xpad->irq_in);
+		flush_work(&xpad->work);
 		return error;
 	}
 
@@ -2211,8 +2212,11 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
 		 * we're waiting for.
 		 */
 		error = xpad360w_start_input(xpad);
-		if (error)
+		if (error) {
+			xpad_deinit_input(xpad);
+			xpad_stop_output(xpad);
 			goto err_deinit_output;
+		}
 		/*
 		 * Wireless controllers require RESET_RESUME to work properly
 		 * after suspend. Ideally this quirk should be in usb core
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

