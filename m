Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916554;
	b=nf6LsdB4eDkzuztX8wHzOI314slGef8MIP3n60YhkQWjbbkibZb2tYFBiLaqR9Bk0pRl
	 wYMZR78cA3awqXBuiPzvD74jskXhGpPvyv92QijHCe5uBNv5KuImbCciKAAOyM5bObBIG
	 VRussNrQAb4cPk0Xi0NbeeM/kKxYO4vn1TqtUbZ13/VJsr73KlWiLX9gRgVesMrO/V8fw
	 /mB3LATbUCR2EcUS1/wnTnmsFc/xy0GOksTreqFLnamW/N9sUgUmyOhLQmXsbEEmhPLx/
	 Drp+nSLspwvVMSOpYPyejvyOLQHV1NXRFKG+PENAe2WKkgNpUkDYpXl7smcZEuPiASg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916554;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=PWYS4uRINawudnuiKkYB0wXxdPwGLB923x+cl/tAg0E=;
	b=i5F1maaDgMREoT5sYQFHyBUPPsRIHoFRNWBVhpNzc7IalgVVmWj8/fKinzdPYYUTG6bl
	 Ph1svK5ya98XhObZRoNbdyFJro3dt3hlbU8KaFpay//GOjsC9G1YrH7vEvdf/I8uXo3iG
	 Y6M/NgJtv2AFaKx3Yr3XIfKk8G+LwmVACxr6G2W2f2rlZlbHk9tl4mCWHJhDzaYK4g1Fs
	 Pajbp/QupIKUg0aK5FKiIOk9AUWeiMrX4PkWpPefJkXBZ28l+EvOicl365MTul8yIr0zL
	 +ToZz1n65MOhGZuc0XC+tD84UAVB6dHVITy2SJoAhzvo1LJy7QSzcMXIkigQQdyb0hw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVHZdPPw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A803606A31D;
	Thu, 10 Dec 2026 15:29:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OVHZdPPw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4CEB71F00936;
	Thu, 10 Dec 2026 15:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916554;
	bh=PWYS4uRINawudnuiKkYB0wXxdPwGLB923x+cl/tAg0E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=OVHZdPPwLHPL4hAlKgmtj1lifon33J1i1ZWQn9Hq3FG324Tf+Hn9hWXRwRAIm7ii2
	 P052ZliOZeFkdTyvWwGhEEMvdnjmkGjDqC9STrBdaBruNeWNGHeUufm9n3Kbb7OCw0
	 EPQgt4zFqAGOOB9df4vVxpvyQG39QL0/4EYnlsUiFqmwnpZpZM2eucEA9md7kzUWIU
	 y1UodjU5mLc67RPzyUzyL/hViQSAwqTfwHl2616AsSpfdxfOV0o2agNEfXXLTTB2cP
	 lXI+8AGy844Pd2DeNAyLbFP0r3Y2uai7ydePeqZFzH4jhieROkGlflGxThf1Pvi3mA
	 1ReoXNHGT/tVg==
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
	"Pierre-Loup A. Griffais" <pgriffais@valvesoftware.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Pavel Rojtberg <rojtberg@gmail.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 1/5] Input: xpad - flush presence work on xpad360w_start_input() failure
Date: Thu, 10 Dec 2026 15:28:29 +0000
Message-ID: <20261210152859.2691009-2-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261210152859.2691009-1-lee@kernel.org>
References: <20261210152859.2691009-1-lee@kernel.org>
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

v1 => v2:
 - Use flush_work() instead of cancel_work_sync() on xpad360w_start_input() failure
 drivers/input/joystick/xpad.c | 6 +++++-
 1 file changed, 5 insertions(+), 1 deletion(-)

diff --git a/drivers/input/joystick/xpad.c b/drivers/input/joystick/xpad.c
index 86f4e756a7fc..4c17486d07dc 100644
--- a/drivers/input/joystick/xpad.c
+++ b/drivers/input/joystick/xpad.c
@@ -1880,6 +1880,7 @@ static int xpad360w_start_input(struct usb_xpad *xpad)
 	error = xpad_inquiry_pad_presence(xpad);
 	if (error) {
 		usb_kill_urb(xpad->irq_in);
+		flush_work(&xpad->work);
 		return error;
 	}
 
@@ -2210,8 +2211,11 @@ static int xpad_probe(struct usb_interface *intf, const struct usb_device_id *id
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
2.56.1.987.g2ec0ab4260-goog

