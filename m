Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796588686;
	b=aQwHT/BwMBFaWCJ10Wf2LCrnarIZqhBFMBpFlEnQG7dthQS1WKvi7yTCSoAdsWUMISv8
	 ivWU1noZf3HyNc2PP6WTNu4HsxTEZiEDvF7VQ6xclGFT+vk6G3QTEoO+5BdueR3cZpsYQ
	 +uxdiXwiEIm01agCarZt3pxnE+dLzJRmDQ1DbI3Mku4ENRlGb8uddrgyWMntxomo9kLvW
	 gWR9UyvTE9sad8KyXrXQ/T513X74TvhjiC5xQGWytT1SMs1Wjh60PJqwZyKS1WIGRfrCH
	 hLLL5eQfBdFu+WZ3UsVxiIRw2slMX/lytmS9oGVL2QVFXPsOvjGb+ogqPl060hvmPoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796588686;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3tOBcvqFEGwyQSJi6UcUDzfm5sLsit/ub36fq8YvNbs=;
	b=2ZeEfcLEhu48TKI0c5ML8G6FJaUVJHarfs3KHn2seGMrjoyM3zPRNrLGkmXOZONlYVRF
	 DfoT+dhtCH0i7sXMtkIBsE3WwnT6CNs1zn8QeT1PtCVlNZ0hCs5szgv+wCs33bxft7uP/
	 bChdkQlco14Bswi4KArpGAGqVVHmXRCNlSjzWxWjG4fosjTr7FIv5+BmiIGJk5bPpO//Z
	 39as2cuc0HY1xqG+iMj7NvxZx6mrviFh0cxVQ9CCdPMKbz5DfCP96/MlZMQAKsNQ+tH7Y
	 X0BZaXFqG87Qq4km/DyRtx3bYtTrRPs0uwaxIRf+PopJcc+MANDcLB03QRFJ0lp7+wg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuGFfAgs;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D08606A68B;
	Sun,  6 Dec 2026 20:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WuGFfAgs
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796588686;
	b=zmIK3+cYCXo/hz2T+45Y0SzBTykXh0wPIC8ufJg2d7y9YCkzQLquE4wei0fgUHlKEf4X
	 j2k2sJAMw+i+x1YOOqXqUaTeiT2H2tS3fZ3aMJj1lWvDxIfsi6NQI+6yYOLUFDKgSW5YN
	 vYzsnCnqpoVN7F1iQWoBvP4OEN4yAcQ8lo5FDC0EZpgVIqyO0AVnf1F8dJmGBdRZKWZQI
	 /m4TimEWhagkCd/VVVgTVoewkfG9DcoM/xa2uonNm4LyFwF5HMt5Yx8jQdyhal3Cya/O4
	 HaydefH5G0NwrTzmv3kuC+T4OUnQZ3Xer6LBEkMQu85/mH8HOtZhOGIIAYpCbg8kCqw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796588686;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=3tOBcvqFEGwyQSJi6UcUDzfm5sLsit/ub36fq8YvNbs=;
	b=l+qNdSdDeHsj+lg9ReOQg3QpHpXoNNFat+ytS2qpCOgYo2kDcvhAaU3VQk93TmXfFgR7
	 ZYzQ9iJjWrJ4OGsfXxm77LrEnkkr9OMqNpWKyDceeYu4Vrv1/cA+FPLOaNFxkCDWzpeTA
	 jY7Ozv3qO16URDntxSNbbxMnzLf3tD9PJ2Gshn+oaskk018Jfec0jvljpxF+NU/C5fdgr
	 /rW7Q0Ap0BWytgFiim6Sv5W8ftffIHXw9kYjZhni8LGpjxN3eBmyjJnrLUz72pvicr03Z
	 WWz6fGD058pSyypspHao34BndynQjm4LIDeqWkrEUeYMDfjEsjMc8FLBtUrzAAjOg+w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 228C01F00A1C;
	Sun,  6 Dec 2026 20:24:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796588686;
	bh=3tOBcvqFEGwyQSJi6UcUDzfm5sLsit/ub36fq8YvNbs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=WuGFfAgsOZZhl2kDRFBjPuT4YdSq30Qe5FlW8kmjxOt6lRoygKkTHjt/hm4wW8hiB
	 l4uL+p7a9nQNEDEZbmtVki4oETYe6G18pnq/Ahe5QVIuD0T2HKko8vAelAbeO2OJ5o
	 T9FfGU6hZjSN/S8yGwxVCDa1vCHabht+Y99ZK6CHnriYplk4wrzdxu7rc5iG9f6PWE
	 oDurcYjCzEC98htKHTp80BKhNEcdrIjxVN9we0hvUBsltYqNwtCIDVVv9lwlXio5G+
	 1IgWaakQfT/3h4Ga0r0sywQdngUv2qoK2Cgt8NSPfDZonr2BPpp6kuj+g/4A8hFpoV
	 ypjC3E2+nDL1A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id A7AD950923;
	Sun,  6 Dec 2026 20:24:45 +0000 (UTC)
From: John Iliopoulos via B4 Relay <devnull+jxftw2424.gmail.com@kernel.org>
Date: Sun, 06 Dec 2026 22:24:41 +0200
Subject: [PATCH 1/3] HID: amd_sfh: Zero-initialize cmd_base in
 amd_stop_all_sensor_v2()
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
Message-Id: <20261206-hp-envy-15-eu0xxx-v1-1-1a989fda86e5@gmail.com>
References: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
In-Reply-To: <20261206-hp-envy-15-eu0xxx-v1-0-1a989fda86e5@gmail.com>
To: Basavaraj Natikar <basavaraj.natikar@amd.com>, 
 Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
 Shyam Sundar S K <Shyam-sundar.S-k@amd.com>, 
 Nehal Shah <nehal-bakulchandra.shah@amd.com>
Cc: Basavaraj Natikar <Basavaraj.Natikar@amd.com>, 
 linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
 John Iliopoulos <jxftw2424@gmail.com>, stable@vger.kernel.org
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796588684; l=1127;
 i=jxftw2424@gmail.com; s=20261206; h=from:subject:message-id;
 bh=oZzusdiPPlJ8OnXGUz7kUOk/fGd7k27AanMzzKmdLBQ=;
 b=5QFxX+ArSfmsJnyHdcrzaVhwwI9oDKUiDNC/BnoGMfMFBO6/bhCZIAqOgdCSissjAk5RV/JTj
 DqWyH005gDOAfvY/m48A0A8Q5XJWg+zmQaqkm+cKL3qJBmCgzrB8N2u
X-Developer-Key: i=jxftw2424@gmail.com; a=ed25519;
 pk=kokTwlnFtTcpG8liv3lGUg+Y2tGGGteb56/A5axd8ps=
X-Endpoint-Received: by B4 Relay for jxftw2424@gmail.com/20261206 with
 auth_id=1770
X-Original-From: John Iliopoulos <jxftw2424@gmail.com>
Reply-To: jxftw2424@gmail.com
Content-Transfer-Encoding: 7bit

From: John Iliopoulos <jxftw2424@gmail.com>

Unlike amd_start_sensor_v2() and amd_stop_sensor_v2(),
amd_stop_all_sensor_v2() does not zero-initialize cmd_base.ul before
populating fields of cmd_base.cmd_v2. As a result, the rsvd1, length,
and mem_type bitfields contain uninitialized stack data when written
to AMD_C2P_MSG0.

Initialize cmd_base.ul to 0 before setting the command fields.

Fixes: f264481ad614 ("HID: amd_sfh: Extend driver capabilities for multi-generation support")
Cc: stable@vger.kernel.org
Signed-off-by: John Iliopoulos <jxftw2424@gmail.com>
---
 drivers/hid/amd-sfh-hid/amd_sfh_pcie.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
index f48a096a6d2b..f70669bb403e 100644
--- a/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
+++ b/drivers/hid/amd-sfh-hid/amd_sfh_pcie.c
@@ -95,6 +95,7 @@ static void amd_stop_all_sensor_v2(struct amd_mp2_dev *privdata)
 {
 	union sfh_cmd_base cmd_base;
 
+	cmd_base.ul = 0;
 	cmd_base.cmd_v2.cmd_id = STOP_ALL_SENSORS;
 	cmd_base.cmd_v2.intr_disable = intr_disable;
 	cmd_base.cmd_v2.period = 0;

-- 
2.56.1


