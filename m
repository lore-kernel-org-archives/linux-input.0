Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916581;
	b=jMlgtAVzhhK9f7NgdSc1GAavpuxQEru05ZPXHeXAs0a8pggg5x9TjPVQOfuHS04WsgTR
	 uwujq2AothI17CgDzM8idyWodQtE+AZe4683Xh9EtFYlzv0Z+R/+DauyqAv0wfNch+OeI
	 vbsWwlHW7JF44eUEAmnG+1eJZeEmTu3Lk5xPdzqtaT+IYJOEvUUpZBDK4Q7MJQwXV3e6m
	 VMJ3jhCYKqv1+VjRLv6tzqlFf75C6X5maDYKRjyfz+6KHtVA0Mn3Q6slIlcpBnALvIDLV
	 rVYaJn4vy0WHnmanHkO5Z/SyAN3UewUfUOU/+9Gzs/UA5Q7JfZJjIF0HaZ/4zKue14w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916581;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WvmAd5DIXpBTVQgIhzMjdp5s1anP0IWElSdqO2IZDfc=;
	b=XsVamijUPQA2Jz2jTLo5X5XAv9NylqI3AkFQSaBmMNFh1nQEdugTwyNdLcBdXRLYekNN
	 oJFieR6NjbgQ4DvlkaY8cuEMiM6/tjs0VP0Vbk3eNzFNOi4EddtI1B+i5ba3EHMejFLDK
	 zYUOZDTN7P4e9EOIhMHJ1NZPOw+3EcgVco50MNnMibFnxcwjOlaWCniXEXuy017MpIwDd
	 5dpwRtTTUYVrGPDt0q8Rf960SCb5sz7wMfzSI14SZ0b/AOjo609CL4tziUGFjg8EGoVK6
	 nJtnMxSOcGvQFotoh0zMoCQVYYG9l+nnkE84uJkWzP7DBPC9W/p9pcAYmcjSK9OyO4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXhxSNpl;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 624CD606A32F;
	Thu, 10 Dec 2026 15:29:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VXhxSNpl
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB3781F00A07;
	Thu, 10 Dec 2026 15:29:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916581;
	bh=WvmAd5DIXpBTVQgIhzMjdp5s1anP0IWElSdqO2IZDfc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VXhxSNplU685r5HnLDPQziLxyGYmbETVno6ToPULqyLsUxh5H68RtQa4QsjQMES/c
	 wgHHl3cMykzAZ5dcWOZHHcAn+QetnKmGTp0/rMJFBBY/w/1llNkitOuiVjaLOPy6Mc
	 F/nNxxSyWT3015vUClja6+lCy99cZCxFXdtSD38bwYAN9EAjxUgva+Z01immtBZ0H7
	 YFSzmziXTwYYzPCEY4jHcFye2+7bXUUpfaYSjzGjdxu3/xu8wWDB9cdkqAvt8cE0a9
	 UCzZNQ4JxMrS+glrjeTmbWC02EginJAOFIrSlthQvs8kpAdf2/serVrYQh+wPLO1u5
	 9ovA08e34yjWg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v2 5/5] Input: goodix_berlin_spi - validate SPI max transfer size
Date: Thu, 10 Dec 2026 15:28:33 +0000
Message-ID: <20261210152859.2691009-6-lee@kernel.org>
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

goodix_berlin_spi_probe() subtracts the SPI read and write prefix
lengths from spi_max_transfer_size() without checking that max_size
exceeds both prefix lengths.  A controller reporting a small maximum
transfer size causes an unsigned size_t underflow (or zero
max_raw_read/write), bypassing regmap transfer chunking.

Return -EINVAL if max_size is not strictly greater than both the read
and write prefix lengths.

Fixes: 3aa182bbc5b6 ("Input: goodix-berlin - add SPI support for Goodix Berlin Touchscreen IC")
Closes: https://sashiko.dev/#/bug/linux-a8b8e506-08b4-44c4-bf67-3c8ef31c6da7
Cc: stable@vger.kernel.org
Signed-off-by: Lee Jones <lee@kernel.org>
---

v1 => v2:
 - Drop the match_data NULL check and only validate max_size as requested
   by Dmitry Torokhov
 drivers/input/touchscreen/goodix_berlin_spi.c | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/drivers/input/touchscreen/goodix_berlin_spi.c b/drivers/input/touchscreen/goodix_berlin_spi.c
index 01f850f484c2..c01e37aa3d94 100644
--- a/drivers/input/touchscreen/goodix_berlin_spi.c
+++ b/drivers/input/touchscreen/goodix_berlin_spi.c
@@ -140,6 +140,9 @@ static int goodix_berlin_spi_probe(struct spi_device *spi)
 		return error;
 
 	max_size = spi_max_transfer_size(spi);
+	if (max_size <= max_t(size_t, ic_data->read_prefix_len,
+			      GOODIX_BERLIN_SPI_WRITE_PREFIX_LEN))
+		return -EINVAL;
 
 	regmap_config = goodix_berlin_spi_regmap_conf;
 	regmap_config.max_raw_read = max_size - ic_data->read_prefix_len;
-- 
2.56.1.987.g2ec0ab4260-goog

