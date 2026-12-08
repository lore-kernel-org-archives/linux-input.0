Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796745752;
	b=rj45kHmIo8Pp/fQyk7qe9FeCLiiGPFDMO8CRNvXqIknIkxBluoHfrDEF5M08nPkFehiE
	 L0tHvA9rpHdN0xrXdlMOTc+KtFE/kUt1lfHayp+8smBIsO/314WLK44z0SLHeW6PM/ro+
	 C4f0+tivtzEJRSNRFgkunllHBBAYxM1uF1QHMyvxx2pPi1uYhSzmt5/SF7BaJq7k3pgY5
	 llwCz42Cfq4NbrxRwe94W0ssPdCwkUzzDh8TQWtRwyrMSXrtybAmkm2LfifRuFjg7ONJD
	 iSIxFqeMnQkPadepcP6QqsowEW4CJL6A0nJMu1TpYOXz5MfQ2txcE+Mi2emMiiHuz9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796745752;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=nC+ulJqMvilFgNHO2tTVhKAB5qSzbF3Geobxjj15X10=;
	b=U5S9Mzx57R04opUWo6IuW/eUHqxc10qVEW9jQd8PefMFH4uGKTxzvKyfNDnYNVdyGCQq
	 /OpgsHAGLIQ7VWFqk4uVNSfTHb3cQBE6kwevIYgVeluzl5VYh03ziRdDUoPjs7hOYKgi8
	 1hvcoiHR/t2nNANevp1liaqfx4MhVNHUM3mwnNmx8F617OuLwPsljfoIWjyoSXs6G7n6C
	 Kt4GOyUgK3DLGJmOqYPjFsWxYeHEH+iEB6x7jKIpD7sv0WsuAuCjEBO36hChfoIHv7TTT
	 Uw6KMaNrjW5jzZ6Zw8y+uimtiW0mJeHMoE8V5xVeIafZFZYi4o07dT5mJxDeh4q/Evw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL6kxNwq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA802606BABB;
	Tue,  8 Dec 2026 16:02:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HL6kxNwq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 167361F0092B;
	Tue,  8 Dec 2026 16:02:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796745751;
	bh=nC+ulJqMvilFgNHO2tTVhKAB5qSzbF3Geobxjj15X10=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HL6kxNwq9jkj1CEA1patnzq49osYdAv3KTBDvTiBHFWpm5YiTSybI7VpdlUK4BLKf
	 OrDTcvAAw8HiL2goSzYEa+RyJUj8/yTGzYrRL8k+zJo89eVTj2CArRuwubJ+713iDb
	 iamM4F+55PiBaC7G/fnWtuZI2kX4zvPYo04CrzCAkdxYWLQLUMkZIXx2SEsDLnORbN
	 8lKurwfJj/t5s065+iF4w5x6EkuK7Ump7+g4Yfy8q/vk8Fm4m4jOsM2h+ipxoO6gaT
	 0B+zQHEaGtoMU6toC6ESQRStsEEPxGXdx7JtPRHopgrQ7RuromfCvTxhznO4csUJxU
	 vVT4nSXUfdslw==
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
Subject: [PATCH 18/19] Input: serio - use the compatibility driver attachment API
Date: Tue,  8 Dec 2026 18:01:28 +0200
Message-ID: <20261208-usb-fixes-v1-18-61674379a6f3@nvidia.com>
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

Manual serio binding holds serio_mutex, but generic sysfs probing does
not take that mutex. The two paths can race while updating driver state
or cleaning up a failed probe.

Use device_driver_attach_unrestricted() after the port ID check to
centralize binding and cleanup. Acquire the device lock with
device_trylock() to exclude generic probing, returning -EBUSY instead of
waiting while holding serio_mutex. Map legacy -1 connect failures to
-ENODEV in the probe callback so they are not reported as -EPERM, while
preserving errors returned by the attachment helper.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/input/serio/serio.c | 29 ++++++++++-------------------
 1 file changed, 10 insertions(+), 19 deletions(-)

diff --git a/drivers/input/serio/serio.c b/drivers/input/serio/serio.c
index 54dd26249b02..f239217d7de4 100644
--- a/drivers/input/serio/serio.c
+++ b/drivers/input/serio/serio.c
@@ -83,26 +83,15 @@ static int serio_bind_driver(struct serio *serio, struct serio_driver *drv)
 {
 	int error;
 
-	if (serio_match_port(drv->id_table, serio)) {
+	if (!serio_match_port(drv->id_table, serio))
+		return 0;
 
-		serio->dev.driver = &drv->driver;
-		if (serio_connect_driver(serio, drv)) {
-			serio->dev.driver = NULL;
-			return -ENODEV;
-		}
+	if (!device_trylock(&serio->dev))
+		return -EBUSY;
 
-		error = device_bind_driver(&serio->dev);
-		if (error) {
-			dev_warn(&serio->dev,
-				 "device_bind_driver() failed for %s (%s) and %s, error: %d\n",
-				 serio->phys, serio->name,
-				 drv->description, error);
-			serio_disconnect_driver(serio);
-			serio->dev.driver = NULL;
-			return error;
-		}
-	}
-	return 0;
+	error = device_driver_attach_unrestricted(&drv->driver, &serio->dev);
+	device_unlock(&serio->dev);
+	return error;
 }
 
 static void serio_find_driver(struct serio *serio)
@@ -744,8 +733,10 @@ static int serio_driver_probe(struct device *dev)
 {
 	struct serio *serio = to_serio_port(dev);
 	struct serio_driver *drv = to_serio_driver(dev->driver);
+	int error;
 
-	return serio_connect_driver(serio, drv);
+	error = serio_connect_driver(serio, drv);
+	return error == -1 ? -ENODEV : error;
 }
 
 static void serio_driver_remove(struct device *dev)

-- 
2.56.1

