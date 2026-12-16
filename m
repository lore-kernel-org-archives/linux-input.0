Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440221;
	b=RlkxXBd5wk+Azy2GC6al0CZk4Jq6nMTKGWrjghSwKbFmdc72htwZxLQn6n0W5GZUC94u
	 VevErbqlVRz0kSejvRMRRRE9BlJO7wQltEUcVt93ig06JqOJ6lstIr127LiPrd/aLoJg5
	 dWh3yyIVPyVxIvlBFA2KmjuDzc8juj2seBLCdZUsInPVB0VouZNKfyNtZjhwIjOdVmnz8
	 2e5PtmbbUiV0zZfaTOg1vVRha5O7yT00SOB/WwWOfbNmeyWRGBSfsaXZX3SjJ9+YbKjKQ
	 fgeOfUg2XtZQ/0WVdLQSE6/srcvlKIiaZ4d4zDZj3/krgQ2gzCD43hel2JpFd/mm0Ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440221;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=cTMO5Y24NzwFSOhnTvKi0WkgdOMJGh9uGX3qwsFMkps=;
	b=45pInlu23VrKKtV26azy6PnQCgyaJpDM6ibeKD0EEOcIDJm2unm/Y7eJ9mb6e8r9e8J6
	 I4KUs53p0ECLouua6gLkYhf5jju8wqYqP5IEKKEh3OsrMBHmS65F/uhFk3wzHNw8QefFA
	 Ei4az1VvX+in4DF9cU4mJ4uKkxlKSgBfqm8jRNCE3hdvF2BaFKt2rR0RPUg7Uy7O6/V54
	 dj32mHXVBVD1dnJWGzOlAsBa35zAXToqVMsOCXdNphE9QGqR6Ve74N5XiWZD0Nqf7FfwJ
	 jGJkJtDoqGy5P9dFA01RP4+2b5zYtfH5/Yjci9LZkIo4EDHFYd3tLCRFmYatuP9i02w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ho+xHVzT;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00A9C606A324;
	Wed, 16 Dec 2026 16:57:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ho+xHVzT
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BA0FF1F01562;
	Wed, 16 Dec 2026 16:56:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440220;
	bh=cTMO5Y24NzwFSOhnTvKi0WkgdOMJGh9uGX3qwsFMkps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ho+xHVzTXTajqO2dfwmSw5BBEfgAEYz8B0YaPp1Y1akg5g0QkoCbwtiwSOYXdxcoX
	 A5VW8kOiAeo+svBCCXYbhPwgPmFZdTsCqZ0Co5zM7YvXDXIkQkrlzU8UTVxaTCOE+H
	 Vwcdq9bBXwnTSb2dw1rDaT5fYQz8pF/+3KvfEkXz+ege12nR8UQBAsRwvk/pjQET4a
	 6tTMRfDNbza5coTJSGbj9KUfsR3LwOyM2/ICeE30dJeqCEmDw2RmoI7RK1tV+in8TF
	 LOi3yVr2iCGHEci3qbHDZQePpWr0Q6/vYbFfcy2+vFgoPFXVcoEHIaehwgNzvx2Z9W
	 t+0ncYjy7rrPg==
From: Leon Romanovsky <leon@kernel.org>
To: Johannes Berg <johannes@sipsolutions.net>,
	Marcel Holtmann <marcel@holtmann.org>,
	Luiz Augusto von Dentz <luiz.dentz@gmail.com>,
	Chris Lu <chris.lu@mediatek.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Johan Hovold <johan@kernel.org>,
	Mans Rullgard <mans@mansr.com>,
	Dan Williams <djbw@kernel.org>,
	"Rafael J. Wysocki" <rafael.j.wysocki@intel.com>,
	Alexander Duyck <alexander.h.duyck@linux.intel.com>,
	Bart Van Assche <bvanassche@acm.org>,
	Lukas Wunner <lukas@wunner.de>,
	Alan Stern <stern@rowland.harvard.edu>,
	Jaroslav Kysela <perex@perex.cz>,
	Takashi Iwai <tiwai@suse.com>,
	Cornelia Huck <cornelia.huck@de.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	"Rafael J. Wysocki" <rafael@kernel.org>,
	Andrew Morton <akpm@osdl.org>,
	Jeff Garzik <jeff@garzik.org>,
	Nipun Gupta <nipun.gupta@amd.com>,
	Nikhil Agarwal <nikhil.agarwal@amd.com>,
	Pieter Jansen van Vuuren <pieter.jansen-van-vuuren@amd.com>,
	Danilo Krummrich <dakr@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-wireless@vger.kernel.org,
	Luiz Augusto von Dentz <luiz.von.dentz@intel.com>,
	linux-bluetooth@vger.kernel.org,
	linux-usb@vger.kernel.org,
	Greg Kroah-Hartman <gregkh@suse.de>,
	linux-sound@vger.kernel.org,
	linux-acpi@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	driver-core@lists.linux.dev,
	linux-input@vger.kernel.org
Subject: [PATCH v2 17/19] Input: gameport - use the compatibility driver attachment API
Date: Wed, 16 Dec 2026 18:55:37 +0200
Message-ID: <20261216-usb-fixes-v2-17-a9e33604eecc@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
References: <20261216-usb-fixes-v2-0-a9e33604eecc@nvidia.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
X-Mailer: b4 0.17-dev-d2b70
Content-Transfer-Encoding: 8bit

From: Leon Romanovsky <leonro@nvidia.com>

Manual gameport binding calls the driver's connect callback without the
device lock, allowing it to race with generic sysfs probing. Normal
probing would run CONFIG_DEBUG_TEST_DRIVER_REMOVE under gameport_mutex;
a disconnect callback that unregisters a child port would then deadlock
trying to acquire the same mutex.

Use device_driver_attach_unrestricted() to centralize binding and failure
cleanup without the debug removal cycle. Take the device lock with
device_trylock() to serialize attachment with generic probing. Return
-EBUSY on contention because waiting while holding gameport_mutex could
deadlock with probe cleanup that needs it.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/input/gameport/gameport.c | 22 +++++-----------------
 1 file changed, 5 insertions(+), 17 deletions(-)

diff --git a/drivers/input/gameport/gameport.c b/drivers/input/gameport/gameport.c
index 9707b155bc94..88b1a3464bf3 100644
--- a/drivers/input/gameport/gameport.c
+++ b/drivers/input/gameport/gameport.c
@@ -216,24 +216,12 @@ static int gameport_bind_driver(struct gameport *gameport, struct gameport_drive
 {
 	int error;
 
-	gameport->dev.driver = &drv->driver;
-	if (drv->connect(gameport, drv)) {
-		gameport->dev.driver = NULL;
-		return -ENODEV;
-	}
+	if (!device_trylock(&gameport->dev))
+		return -EBUSY;
 
-	error = device_bind_driver(&gameport->dev);
-	if (error) {
-		dev_warn(&gameport->dev,
-			 "device_bind_driver() failed for %s (%s) and %s, error: %d\n",
-			gameport->phys, gameport->name,
-			drv->description, error);
-		drv->disconnect(gameport);
-		gameport->dev.driver = NULL;
-		return error;
-	}
-
-	return 0;
+	error = device_driver_attach_unrestricted(&drv->driver, &gameport->dev);
+	device_unlock(&gameport->dev);
+	return error;
 }
 
 static void gameport_find_driver(struct gameport *gameport)

-- 
2.56.1

