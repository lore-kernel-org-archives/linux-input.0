Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440201;
	b=JKQkPgADVgbW57ymRBxwR4peGA/H44wNnErSLP2G+k6aPpjWah5zuBkGzqBVBvSLpyhI
	 Ohso35yrL4wk3Tql6xnMwK+NjirkdHJ3hhxgj5VmrhlApa/0Rjk2wp9saS1p2pwJDLorl
	 OwpKM7H0h4IllJV+xZwHuY1g6xHR9I4pE8DXkpxoyw2pbo4yQLbPMkhytq2T4D+nH7IfL
	 LKb4ORvKRPZryFANhtlRp173IKOXLuThXrTF+qUY2NeSC4SFs8jxWKIyqx8ay+Ft52VK/
	 LlpYBrw/KHTBi21Npx2RHTYkYb3vwGIhWOpa6ay/v1VPSEcIu1Mn3/fUNeWNdHNbyzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440201;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:X-Mailer:
	 Content-Transfer-Encoding;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	b=sNLk1xJj5zc/0bG1F203uldjA+tLyBbZUh9A9gVcdHNEFPvagi0TC82KaqNGrL+ZknkT
	 oJSX7U6W4XA+VAF1GQbpluyWnOip7TpdYFfKuRXpUU3t/eWO9BGCCnc0rGr0j8th32YjW
	 r2kMkG87OWrypH8mOP72NZWk9SfWGlmdiAd5eQ/3Jj+Wd4Uk5cVaAAN9vWdpzoDa7aCeg
	 +MLueCqpOnA4v8kU288lLReMRROaHDY+KUSNkLnv4b8UaHrWboF0A5xDjYant8xEgB757
	 FcdcccF3AwVuNDq04wKo9bUovTuU/0+gI5mbpfM5odCQvyr6xWNLYMvod7PuovJ2EFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwKxKSBE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05AA0606A333;
	Wed, 16 Dec 2026 16:56:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YwKxKSBE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F3E0B1F0156D;
	Wed, 16 Dec 2026 16:56:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797440200;
	bh=/dyempvKqC2hLw40tgyobjuxSjvbz/vnpIvLlXpMnQ8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YwKxKSBEw5U96iZW35LVwY98kggcbjveHWLmdk3Y2+3Ssw3YgIjKsn1TuyxrX5OFN
	 2h87dSIXE+q6wedLZEBKLK0qmD2jbWpnZN1d9+DjT0RuRoB9BptP7ZpHOsbTtLkBka
	 B7bBadBJlv5XAQDP9C9cescA00iKyc9JDuUcovMl99agWDEV1f3EqZvUMhtqUuXae0
	 H2Z6R6XhjJIe2Ht3ufaDgD7hPTMh7hCflYerwwANa0ybxKdgRNpWb/tLk1aHUCWgzi
	 UyoXk3l1dd6wzlatH7LBGhvAOt//JEPbA/WRACV9zFjQjGHZ/rmFmFXRrCPA6P7QxL
	 OI4X6M3IahsAQ==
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
Subject: [PATCH v2 14/19] cdx: Propagate DMA configuration errors
Date: Wed, 16 Dec 2026 18:55:34 +0200
Message-ID: <20261216-usb-fixes-v2-14-a9e33604eecc@nvidia.com>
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

CDX reports successful DMA configuration when firmware setup defers or
default-domain acquisition fails. Driver probing can then proceed without
the required DMA setup or IOMMU ownership.

Return the configuration result so driver core stops or defers probing
instead of allowing a driver to use a rejected domain.

Fixes: 2959ab247061 ("cdx: add the cdx bus driver")
Signed-off-by: Leon Romanovsky <leonro@nvidia.com>
---
 drivers/cdx/cdx.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/cdx/cdx.c b/drivers/cdx/cdx.c
index a118a89a7779..0a030bf52269 100644
--- a/drivers/cdx/cdx.c
+++ b/drivers/cdx/cdx.c
@@ -367,7 +367,7 @@ static int cdx_dma_configure(struct device *dev)
 			arch_teardown_dma_ops(dev);
 	}
 
-	return 0;
+	return ret;
 }
 
 static void cdx_dma_cleanup(struct device *dev)

-- 
2.56.1

