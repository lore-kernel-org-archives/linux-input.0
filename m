Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797181828;
	b=uKZd/6xsT8NGrUUsmR7D8cbZYdcOiz6zFUpEyxLOVSxLUojzMytYJmck4l0zT7pzMojA
	 Vzb0V+6mvbkDCf+Ji4PBfqlLg5bD+hXwHXcpxvAPxpMZOmrbfdDaIQtEWefAaRMQWKiv+
	 3KXP+0JE2wzKTf8w8u6yDw7OCiqRJNKcDRYBLeOrEhhmL1OmLQpkHdK8PMZ6r88lIutqb
	 ajSFOuRnj+HYosNWxnVJOK5qjitVDETd6s/lMC94P/y+2EzSYun44Xc9ULtwTkfTFI1Ci
	 MzieEMcpUzJWvG4+8m/HTIoSanM1xT0cpyX+ofvKsDspn0gwIqdT45E+J991TpohonA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797181828;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=bzpnYu7l9sH1dxgFYXWQytr2QJd86z6fspgqpwqdriE=;
	b=QZloYsQZc0e+FoGtgLq5Vb+B8GUgBpRFY0LwSkPM87UrWzIJ0qJB//s+JptcI6X2pFVg
	 OzFBn0UQ7zxTfz+8Ad/Be/M6Oz2XW9T4YpuBjkDvw2QKN2jcIwJmd7wVNuvEWDyRMf4EA
	 CnMfQvwYIsVD+oSuyu9zc33QlxeTDHHlIFbrHZvGZnKQThF8TU/MDokF1B52q0rPc8kv7
	 DwM/YgPUfzfncBc2D0qOA7NvcmIkQKl5V3dbCzgx3mNGxySebYvU/bigXd1vTSir9THwG
	 9Xik+sSU0pcnq/VtBNUUHSK3e5/cUwAn+NMRvR87AC7EcSxUZe67RxF54iTeJyvWpmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADdvj9nS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A955B606A33C;
	Sun, 13 Dec 2026 17:10:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ADdvj9nS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 290E71F01566;
	Sun, 13 Dec 2026 17:10:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797181828;
	bh=bzpnYu7l9sH1dxgFYXWQytr2QJd86z6fspgqpwqdriE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ADdvj9nSjFgvd5i+AmNKcKOCNHTdbwwbeorrum0XKfOXN9vPIGt2s9tWD76Uhsvq7
	 rdpiWiLkHMC/tnUMxZPXiXMhlI8L9vAU1eAU9LZvMfkFk5a6SYvIChBQ9DMd/3Q0Es
	 mdcnxJW94iUvVreNupPm8HaaLEyk61Z5sos26BSynDlc5w3TeXkUqPHJV+K5Gz/z3d
	 uUa61CWS0QSzgQIcjg1NLUCTxBe5dYiq4z/IFS1npzf2ZmGLvOUNrB2jPq69jpifXj
	 Yjj69WzTXE9jgQoB8UxDsmvYMToE2hAOxelVfZCCzMBi6NFIDoxQNoclz0RbRqSp6+
	 9LZViYpLOjpzg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Roderick Colenbrander <roderick.colenbrander@sony.com>,
	Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	=?UTF-8?q?Barnab=C3=A1s=20P=C5=91cze?= <pobrn@protonmail.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 9/9] HID: playstation: Cancel DualSense output worker on create failure
Date: Sun, 13 Dec 2026 17:08:17 +0000
Message-ID: <20261213170910.3500930-10-lee@kernel.org>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
In-Reply-To: <20261213170910.3500930-1-lee@kernel.org>
References: <20261213170910.3500930-1-lee@kernel.org>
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

dualsense_create() schedules ds->output_worker via
dualsense_set_lightbar() before registering player LEDs and assigning a
player ID.  If either step fails, the error path returns without
cancelling ds->output_worker, leaving queued or running work accessing
ds after devres frees it in hid_device_probe().

Call dualsense_remove() in the dualsense_create() error path to disable
further scheduling and cancel ds->output_worker synchronously.

Fixes: 949aaccda019 ("HID: playstation: add DualSense player LED support.")
Fixes: 182934a1e93b ("HID: playstation: stop DualSense output work on remove.")
Closes: https://sashiko.dev/#/bug/linux-b657d8df-afc1-429c-9bf5-b2583501dedd
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

 drivers/hid/hid-playstation.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/hid-playstation.c b/drivers/hid/hid-playstation.c
index 09c9728cecc1..5b713e858cfa 100644
--- a/drivers/hid/hid-playstation.c
+++ b/drivers/hid/hid-playstation.c
@@ -1921,6 +1921,7 @@ static struct ps_device *dualsense_create(struct hid_device *hdev)
 	return &ds->base;
 
 err:
+	dualsense_remove(ps_dev);
 	ps_devices_list_remove(ps_dev);
 	return ERR_PTR(ret);
 }
-- 
2.56.1.987.g2ec0ab4260-goog

