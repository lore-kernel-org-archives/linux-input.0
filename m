Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440166;
	b=rGFbJ2wF61jAWE2kl6tBeFmrgKjkeH6dWomVMOhxuEXUd4O5CZmdMRuuqe5ng+brIxQ+
	 17skDJH+mDc/JGn3Zoy3Tiz9F3WY/EyeLQdDOaWAVK0d3TtYG9Z2ncm0KFbkrajMLmJ7Q
	 dJ9LlxNEQu0XyxCsFUxL99HoeyyoJgdTk7RKcdJpG7eLmyipk0hXGVEWJbiCrnrAn+YUN
	 EoExYZJVEjo3rI6qvWVELit5VYOjpQzLhaXVQIn9aTHNQqPXuu7Gd9kJP2Rj4nSrSd1ic
	 gdDbZl9syfXrTpbbTmN1MfpxqyhMJKW7lcNNLfQMvvKWptF2dQgV+aiG89Y2h5B/11A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440166;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=IGzkv42454hgpwkCGCs2lF0tuk9nzzCiuD68E9MyKaw=;
	b=Stje4ao7N5tn1d6XK22kWbRPDy523X7sz8OBItj4/96barAOcta4MT/RFIXz+Z2hzLL6
	 UCxTs9eHAaG+GysUxIXEeyrDsV6yXhV7pjLLuYGag1LFsGHjtc+W1KpyNNulHHQN4UNm1
	 8lo1kteWx+95Em8gL1GrlCJ8gFM5clI3qox6HNwHJhSFr1AVwXVbQvt1OvLWjPd+H2txl
	 tgQr2A3zzgZYZdOUzUM6cF2HC0yQHVR5imv531RJLWmuf9gwYyUX0hRkJW4taCCnvUprl
	 6F75el8i+71HCwnfql81yp/CmQvWcuvc4ambBrlaVVd6cwa3Em4/PzPxM+RlHjx5fDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbCaJW10;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6DD606A337;
	Wed, 16 Dec 2026 16:56:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WbCaJW10
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 646371F00936;
	Wed, 16 Dec 2026 16:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440166;
	bh=IGzkv42454hgpwkCGCs2lF0tuk9nzzCiuD68E9MyKaw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WbCaJW10NJtiRAqJ9zP3MpS35qSFBkBXSHRKfXU9YIk5ZXSSDDR8htClcyiTTQVTl
	 9IiToqDpdgyIXfDMweyxPRpD6qcn+PZ9sVPKJyVHkqybzAGnjGKHeqj/kMOJNGH8fr
	 ub2PJJFd8OtyBgp33JnzwxipA6XZehERv5CCOX96lOc1rDChvzbsA8UExaDuUb0ikz
	 YQ3el9gsw+T1U6S8Gp9t/GYN4qGZipep38iNWHLZq5XWwodWtuF/ay9I08DfBmtEZu
	 xyUXpyO+S0elrWRpJLyB/DQ/3t1exA3wbdqktp0UdfssFpYYFgOcGikmkHEzTZJ+P3
	 kfR7VXN1UHRqA==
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
Subject: [PATCH v2 05/19] USB: Reject claims of DT-disabled interfaces
Date: Wed, 16 Dec 2026 18:55:25 +0200
Message-ID: <20261216-usb-fixes-v2-5-a9e33604eecc@nvidia.com>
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

USB core skips registration of DT-disabled interfaces but keeps their
objects available to sibling drivers. A CDC-ACM control interface can
therefore claim a disabled data interface: manual claims check USB
authorization without checking Device Tree availability.

Fixes: 01fdf179f4b0 ("usb: core: skip interfaces disabled in devicetree")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/usb/core/driver.c | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/drivers/usb/core/driver.c b/drivers/usb/core/driver.c
index e1de348cc0ca..735ae3310b45 100644
--- a/drivers/usb/core/driver.c
+++ b/drivers/usb/core/driver.c
@@ -28,6 +28,7 @@
 #include <linux/device.h>
 #include <linux/slab.h>
 #include <linux/export.h>
+#include <linux/of.h>
 #include <linux/usb.h>
 #include <linux/usb/quirks.h>
 #include <linux/usb/hcd.h>
@@ -560,8 +561,8 @@ int usb_driver_claim_interface(struct usb_driver *driver,
 
 	device_lock(dev);
 
-	/* reject claim if interface is not authorized */
-	if (!iface->authorized) {
+	if (!iface->authorized ||
+	    (dev->of_node && !of_device_is_available(dev->of_node))) {
 		retval = -ENODEV;
 		goto unlock;
 	}

-- 
2.56.1

