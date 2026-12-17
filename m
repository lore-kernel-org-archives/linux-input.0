Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797527754;
	b=RSPctYMdjusAPQRkEL6wI0FHSgASK2HFPePQ51I1T0sCfIFSzuazMvMgUxZEK7f/2sqG
	 5reWuWvzaaMMsaHiet3Tw4MqKH9oa22sLe1Fb7EguCcbKCkLvMJAvQrT5S2IuNJn7oemc
	 IVS+xOYaNxeLJ3CPeYiL+xhB2GykDdbzDW9KMsiWNF0oEp3TUwReyH3r1SBmpXyMN6Tpw
	 6vp6nzldDMXhMnSKM7UMfFq1uy64Lqf8r34aDloGlZpzAEKKr6C0rpu6yVEfs8P0bNoUZ
	 nB2QqUVaI8mF/HU29jvi0PwiGtwiy6lNSD81K3ECR05+28ZkqHYJzRsSXspubSqZw9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797527754;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cWNVdSFp7WkPFiQV3bBSRvQbfSfhQTn91cpbS8w2seI=;
	b=QSGpxD7X2gWPZDWpRRW76jn5abxEvE6Xni96nPxg4HGHgnkaWZHqaPzTY8jybFM+gzt7
	 jbVsz/od1m6bPl6t4rTBKtn1udTqVFKuYbFw2G+iVTu0wgFMJ5wLqz65pSpgL8luZSUei
	 T3uEZ5hc+GLdHN7EuBilKCgfdn7niAEmQ+Q9eapiRYbNZFhGGQ9BKxnvVr6gKJ1RVlT/2
	 kHj8Yey9LW6YNPm2eFzDKwDvxLYLDlxuPiJc7B2pp5knfjAjrbTbh/bvMxpcMqhSKq/l2
	 W7vGSZizicHkOlnZt9Z1lkR9cPsX2mci7yTd4NOf8s9KFQ0yFFBo1mwVWQBG0yUt1nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0yapHVU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57252606A333;
	Thu, 17 Dec 2026 17:15:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=I0yapHVU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 964141F000DB;
	Thu, 17 Dec 2026 17:15:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797527754;
	bh=cWNVdSFp7WkPFiQV3bBSRvQbfSfhQTn91cpbS8w2seI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=I0yapHVUzqgCp57PbexpV1CWtfEtOaHwRTBXX+I+JAG7Yks0DS6PsHqiQhDPWp64y
	 dHe5qsUuvDV+cZX5GkA70zdyOVzuoV6TbKD5fcb3jDSWdgBvVg/+ULXONRYIW7fJlo
	 UovPNr2tgdmcAsUlI1lN/gfF7iwng62x+oZI4742cubl+YK+FvFMx1to+g8mH91ia/
	 CiXUrrR6r3yG0okbGXoqcR3pzdrOuSmbhbDboWRi7UpHCFAl9uToMa0TNvk558tfYG
	 HIfecufhHrYEVkQgjAs0rKWIOQhDAhLBttP8rTjWKTSmzs6u+YCnwRVVtIlfN5ePBp
	 ZpJhlTOpMJdNg==
From: Lee Jones <lee@kernel.org>
To: lee@kernel.org,
	Hans de Goede <hansg@kernel.org>,
	Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Jeff LaBundy <jeff@labundy.com>,
	linux-input@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH v3 5/5] Input: goodix_berlin_spi - validate SPI max transfer size
Date: Thu, 17 Dec 2026 17:14:46 +0000
Message-ID: <20261217171512.3330867-6-lee@kernel.org>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
In-Reply-To: <20261217171512.3330867-1-lee@kernel.org>
References: <20261217171512.3330867-1-lee@kernel.org>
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
2.98.0.rc1.278.g4ba0cf19fe-goog

