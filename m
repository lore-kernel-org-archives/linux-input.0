Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745749;
	b=dpvCCklQKZjpHOS5HlRf2jWd91UIfzg0+5WbijyEuGWOmoNw0pIOj8+TtdY2VVoulOQ7
	 hVZdvZFaEUVrvOPYxT8dv5vreWJvNgb9BHtrPQenkVKwQl0wXpMHgWuqvfQqcJnN5LFrN
	 KvpQxxfk7s/QbZmJYeCrqwi0/lC7YG/uF1YeqV5skuXdERYzry61vW3FCb2ObifPiOBPs
	 kEJ9HB00hpqnSaqPa94aselWTRUnoC1LHyxrypB7CSFvJM0rHwepr0ZfM1FYdkCdu3UK0
	 ZMwlN6khQRvfGYEKXldYK2YzhQh+ns8sLXbfBwc6I4lR7A0lGIkW2YJ/IPzBUuSXkyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745749;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=cTMO5Y24NzwFSOhnTvKi0WkgdOMJGh9uGX3qwsFMkps=;
	b=g3d4JVIFRB7HOWJY9H2/g8Qr8ezO4Q3LMJ/iFwtKI+3OUrrYaHZpsWa6xHKD+X4jyTcm
	 9GbRCCPjVsysEAUuE6wwrChOzwt92ZzxZdqpj4/XpPamGrQGIoMHww2ugPnSN5LuS1xVd
	 Y+fp0/hwaE74i52tSfXH1ykK/RDQlfBU88MZt+1s+aMBHCVrbrnuynOuGJEDspSuKLgi8
	 77LMUme+hXnaCo+43EBcb4oA0GXm/qpIj4DGBOeO0B1f482hqHTFJ58eQsBl1A5yTma6i
	 LIktnQn9GaZu903ZODuCpAZYktk8V/FmOQ287hbW9uMoF5UtfMWGIBT5JEnrxnjADHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbtSUGhV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CC10606BA9A;
	Tue,  8 Dec 2026 16:02:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=LbtSUGhV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E0E31F00936;
	Tue,  8 Dec 2026 16:02:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745748;
	bh=cTMO5Y24NzwFSOhnTvKi0WkgdOMJGh9uGX3qwsFMkps=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=LbtSUGhVWP678bI72VrCPLRdL73cA+FGNUQCO5mr/SRVqFQi+sA7udM5TVYcXgSYF
	 xjnCePMT/6DRaVeU2jdl0xCLPQrlpQV9i3dctPuQtjddg8NIh9T+6gsOuvp8pQJGJ/
	 uvy2ZpcymwGvmlYT4h9mttuEjbkKdcjQgyCZIJhOj7C9/OqV5dhZnVPo1mJrfQvUHY
	 U9NGZyiXEKMe/lIY+K8hFRhUuz41H0FxJ9OGYamiH+6lQcbqzxv17sCu8bOVJ3q6XH
	 1tFIzc3FYzeIDIKNl0kCP6MpXsOW7JqR4qu6norT3oVf8hrUDkjhZZW+bO7ZtgvBnT
	 sVp49XdHnLQMw==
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
Subject: [PATCH 17/19] Input: gameport - use the compatibility driver attachment API
Date: Tue,  8 Dec 2026 18:01:27 +0200
Message-ID: <20261208-usb-fixes-v1-17-61674379a6f3@nvidia.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
References: <20261208-usb-fixes-v1-0-61674379a6f3@nvidia.com>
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

