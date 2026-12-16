Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440154;
	b=EgLzysumNH88K4rJbk5rYWlNC/6mFUPSyOQFqIIm+qCYz899Us6MZ85J7EBP/bJ4uJa3
	 6/tKr2G/PxqTujTSf30LVy4ZZYvgrt973LRCBYmfE2+9JoXd2BRq2g9bQNdkAbzKKnYo+
	 NWRydbBZvuGZBRkXnUPbMy9FCU/Z6q3H9fc+H0i9tgYJyfkW5Mk8t6TX2nn3zF/9X8TS4
	 bh2c2pvMP6jVBKtiYipVmx2uJWe+M8AbhisbTBsVzfyA0rxgFPvDrlaMqUGJcUpO7BJ+m
	 YzzV5dD/LJDLzGnxBd8TP8eX8oV9uQFCYth9I1zHaN7wypOfUT0hRfvZCbjJQPdWy/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440154;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=nB5li0bL+EJpaY45hJlCLVnL0iVGwmPT96n3vb0fRdU=;
	b=BlxZrt2CsJXA049PMeh827aQzogELfYCyGLWcXg0eLfPQ2ZGhfGA6rlTdoXy+GmXOCI1
	 a1oTrEtKpa+yOyVGPhozd0oyPHzXM4jSyFvCXQ1aftXSPExHIHhej/NGZSKcBo8pL+EnT
	 KjPdh+mfwU2dHmI34IUYqcz+w3OAHwZw8cixmRnjmDWWkD5OZQDfFXWSGzjzcwt8w3LY9
	 Ye4b6erkVvM3xLYikwdPdZg4V4LYqy9ZDSMf0kaaMxhP7y3uGwbpKGepHnV/oUnjeAM1Q
	 VbCdcQXnskMbL7WP0RhIlyXj5UlmaGA4quCS3ezWQw8jmJWyYir7gplq2OTe0w2vuvA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVs1MHZ1;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A523606A331;
	Wed, 16 Dec 2026 16:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NVs1MHZ1
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7C79B1F0156A;
	Wed, 16 Dec 2026 16:55:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440154;
	bh=nB5li0bL+EJpaY45hJlCLVnL0iVGwmPT96n3vb0fRdU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NVs1MHZ1S9bfesNHw1tZte1QH6YEa/Dxsggm6ppYz1TSRvku2jUTZ6Yx7NDLa2eEr
	 uE+D18PqK46zlOj0yHUIkIMSGZxNEx/wv4uuqnZQWyMKyA5j3QGpPHewSNVgMQmyCG
	 lg9kk8Yi6xbUBgE6j2DLLhUbhK+9Co0Ei29jgeyZ1RZEnHWIIDtPavNhFqtLoFN9pK
	 1fFyL0vnv0janar2at9wXa2fmJ8MMy+q6IMYXPPCklfzTxy45DODuueugxBV1bubVd
	 nHe2NcxoTp/OO7qIXRAka5fS3I9SD1I/fUbx2A/+lkAsevEd5gdsib/oUTih6dheL/
	 smObrfStUxc3g==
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
Subject: [PATCH v2 01/19] wifi: mac80211_hwsim: lock device for manual driver binding
Date: Wed, 16 Dec 2026 18:55:21 +0200
Message-ID: <20261216-usb-fixes-v2-1-a9e33604eecc@nvidia.com>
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

The documented API contract for device_bind_driver() requires the device
lock. mac80211_hwsim uses it for a newly created class device with no bus,
so no automatic driver-core path can bind the device concurrently and the
missing lock was safe.

Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/net/wireless/virtual/mac80211_hwsim_main.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/net/wireless/virtual/mac80211_hwsim_main.c b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
index 49ec2948c68a..0ff5e97fcb91 100644
--- a/drivers/net/wireless/virtual/mac80211_hwsim_main.c
+++ b/drivers/net/wireless/virtual/mac80211_hwsim_main.c
@@ -5769,7 +5769,9 @@ static int mac80211_hwsim_new_radio(struct genl_info *info,
 		goto failed_drvdata;
 	}
 	data->dev->driver = &mac80211_hwsim_driver.driver;
+	device_lock(data->dev);
 	err = device_bind_driver(data->dev);
+	device_unlock(data->dev);
 	if (err != 0) {
 		pr_debug("mac80211_hwsim: device_bind_driver failed (%d)\n",
 		       err);

-- 
2.56.1

