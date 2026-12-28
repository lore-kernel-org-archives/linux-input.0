Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=220.197.31.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798474828;
	b=kNZ6fIS8cCt01z08PQi5QdlzsoDKNzE//hyByxfBJ0DGDv5po5FVaXbAQLe0Pi+VkSBR
	 Wsi7bM/cZ61SDRV/xDpqwIDMLVfcjQAmqQaUk0vSKmNJbb00/01AA72zhS4ROOVxK8dua
	 qtOEz31wssCwG4Pk9J5XP+6lIjmF7b6F/KSe5l5qyRqLZtqZJCRNpWz0TBxGolJY2j2vs
	 ds/FlzIhaUAVMYZaCEHMM2YA6gDQnyoiZ3Wj7j9MGNGAMcYv06ykh+AOXLViUVUQzCl2b
	 JHWj7CqncBEO0AhIZCIjOC+nqEo/RYLySTbDdE522pEQ0JrGFBZ2j35dGk1J0Z75uag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798474828;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=jGO17btWpvzCTzN4n9zW47AY6WJeheYp5Diet/uJsBs=;
	b=EOatbFwNAn5cijuB557x1E+MFWxkPF+zAsQNbcT4o89RQ/j4x5taAO0L3NS2pvGXk72U
	 UjsJ4DfqnoHXmTY++nA7Ri6Di8LMYA86zEoN7EfPrWFsJA9tk8+Cbt0zVT1ayknZPKyw+
	 c8nfUObNP0PKbqCF5sPO+xXQXindcdoYnk+6pSFaYUDVtHkconiD3PcyHatpBmZbKaQox
	 ahQG029B8/yxwKo660dLs1s3geOz8hku16u/8C/w5yRmjA0ISbJHnPJmN/4QH30hSDn92
	 0J2+J2O87iXVRKPsnGCtneyPcx4/vJQ60zlkHJYryqBuN8IuxIYkUitlW/ppX9CpE7w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=163.com;
	spf=pass smtp.mailfrom=163.com;
	dkim=pass header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JP5krJn1;
	arc=none smtp.remote-ip=220.197.31.5
Received: from m16.mail.163.com (m16.mail.163.com [220.197.31.5])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 421D7606A31F;
	Mon, 28 Dec 2026 16:20:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 421D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=163.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=163.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=163.com header.i=@163.com header.a=rsa-sha256 header.s=s110527 header.b=JP5krJn1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=163.com;
	s=s110527; h=From:To:Subject:Date:Message-ID:MIME-Version:
	Content-Type; bh=jGO17btWpvzCTzN4n9zW47AY6WJeheYp5Diet/uJsBs=;
	b=JP5krJn1U+yp37niTb0mqOuC/3Ykud7eeQQg05g5vU2zihhCa3NymYmgnUAMB4
	3JStSdMwwtsYbHuo7k8qKn/t+6iLbfsvhyPpHfm26lpAsZKggFaFjS5uNO+AMMPx
	t1lgXMmauxqtFCUVRiswqvpH1En15fppDiBzBNd3rjS9U=
Received: from localhost.localdomain (unknown [])
	by gzga-smtp-mtada-g0-4 (Coremail) with SMTP id _____wDXf9EdjDJrTkVuTA--.20477S2;
	Tue, 29 Dec 2026 00:19:42 +0800 (CST)
From: River Zhou <riverzhou2000@163.com>
To: dmitry.torokhov@gmail.com
Cc: hverkuil+cisco@kernel.org,
	j@metarealtyinc.ca,
	sakari.ailus@linux.intel.com,
	i@seaslug.moe,
	gregkh@linuxfoundation.org,
	linux-arm-msm@vger.kernel.org,
	linux-input@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [RFC PATCH v2 0/6] [RFC PATCH 0/9] input: Novatek NT36523 SPI touch and Y700 input support (RFC)
Date: Tue, 29 Dec 2026 00:19:36 +0800
Message-ID: <river-v2-07-input-cover-20261228@163.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-CM-TRANSID:_____wDXf9EdjDJrTkVuTA--.20477S2
X-Coremail-Antispam: 1Uf129KBjDUn29KB7ZKAUJUUUUU529EdanIXcx71UUUUU7v73
	VFW2AGmfu7bjvjm3AaLaJ3UbIYCTnIWIevJa73UjIFyTuYvjxUca9aDUUUU
X-CM-SenderInfo: pulyv2p2kr3jqqqqqiywtou0bp/xtbC7B6RlWsyjB53FwAA3d

This is v2 of the River-authored series. v1 was missing
Signed-off-by and had checkpatch issues; v2 adds the
Signed-off-by, commit descriptions and checkpatch style fixes.
checkpatch --strict reports no errors, warnings or checks.
Please disregard v1.

This is a corrected series containing only patches authored by River Zhou.
The earlier mixed-author series was withdrawn.

[RFC PATCH 0/9] input: Novatek NT36523 SPI touch and Y700 input support (RFC)

Testing was done on Lenovo Legion Y700 Gen1 (TB-9707F, SM8250-AC)
with Linux 7.3.11 and the corresponding board support.
---

