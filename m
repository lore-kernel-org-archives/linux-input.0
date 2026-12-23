Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798039421;
	b=lOHJFowcHzMJeXSzF5JYvmnpKKiGJ5SIwgmHSIv15cYHI+nZpeg3S9GjnEvNvmd3bZ3j
	 sRDlXMnGNXdaFNre1RnuD3FKO3IJwyjs/kgkeCk+lrWuJrJUPBhya5UqS75LeWhk+DRof
	 hyjWNaK4Ft7PgaOqsd89v9MJHAwSumtDH8FpQQfm0G9Dqa6WrpaDaaKb0Zp6OZwWBFccm
	 HRvVSnK02kGe/74dCqRp1NboWDWgdKFtD3cIe10PSnzjaWJmW9MOthUFcygD+YwPkM/3P
	 QzyugHtdNSxtP0Gp66GSsRDTjZz4VueXh75vM9nX7s9ZWXVN4cPOhp3mk8r1H6SbUfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798039421;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=uUVUuugxox9Ep7cYOD/kr541xczOgF8vjmRlHgiOpY0=;
	b=RAnJzvbFEsZiSZa49fd647R4Mo/IUvTAYnv+D30yOgJQoPCZJ6lSzBs1FukWRyf6hQJ1
	 HjcbaY4OsAFu1tjzcdDAIUEc8OOLja+0Apvm/B0I1jjLfhTUYCf1FxmkJJdXxlmtUibiz
	 xElMWEOUc6rsFmdd9mhgi/9Gow2hpsddOhUmou02F6JZRB83CTWM9Aj8IN7Zm5sAceJGf
	 O8Wx7GYvgy+o2Dtc1yEd9LmX65WqkVQwpBlA/EhULs5lD1GEOb/H9hMkbpiEHn/SGwwdJ
	 LFpv8ly1cr6K0r0ldznDw5roZ7T/IKSDqvi6Im3lyfsHcllLeIYYUJyBNxfonRgVjBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhlK8qpq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F3B5606A31A;
	Wed, 23 Dec 2026 15:23:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZhlK8qpq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F32CA1F000D9;
	Wed, 23 Dec 2026 15:23:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798039421;
	bh=uUVUuugxox9Ep7cYOD/kr541xczOgF8vjmRlHgiOpY0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=ZhlK8qpqxhpEWSYwYBcF3LuY2xF0W3d172fVU7C+Is/JE+FsV3dz7fUZNHeO2KI3h
	 R4uaDYdlTCeDwn6QYsldYO6jI+TwgosqPoT5J1oEuREjU+2/ffNI13bjX/TkZ/12bt
	 yUrMCXn0Y6H9chC3j9ut2nSDnF8yKxGLdVpt1cwAviRhadgiWAnyXSjVOALQV/lDQF
	 J7SRSnQsxvOwc1FXrYRIJ6XKKTH0C7vYES+EPvQqmmkGc+Vm84jzias90PvDf0GsdF
	 LrOlnLQ7CpHK9hB2o91mXHuc2mihep7dPMK4fV2KoYxMSyl/i3G9I1ZTjYchQjSwaO
	 uMSG/+Cn6Qzbw==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v4 5/5] Input: goodix_berlin_spi - validate SPI max transfer size
Date: Wed, 23 Dec 2026 15:22:32 +0000
Message-ID: <20261223152259.2165114-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261223152259.2165114-1-lee@kernel.org>
References: <20261223152259.2165114-1-lee@kernel.org>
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

v3 => v4:
 - Rebase onto latest linux-next (no functional change)

v2 => v3:
 - Rebase onto latest linux-next (no functional change)

v1 => v2:
 - Drop the match_data NULL check and only validate max_size as
   requested by Dmitry Torokhov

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
2.98.0.rc2.307.g244b56dba8-goog

