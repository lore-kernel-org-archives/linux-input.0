Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192095;
	b=NvHvcm9FE/+QICwpMuh+hDJEUTS/lhlfW065bI3/2X9S0uYEPzyWx8u+xSVjC5B1Pz0z
	 dTBwY8ExXCimsacz0BBsEXpjqNhnPlyfrenuhBdhbnkaRThWj5cAM2agQdueh4liCzGmD
	 kqmGBZXMfRUEQOIAWoWUy9Y//zJqTHsu9NM7zxKeqHKPaaEmbcuuzaMPeHqYqDMpbmvMG
	 WHDPlSAnDldaxFT+hQTVw8mjU0jfFjb6PY3FCWcWPAFamXMfzNm8cTo3AEmpYdj9Ncgt2
	 954iKBlQoD/V0DrEYlfc1PhxG5HR8OKhIXOil5uIoaUJxwiCnUsFZpp5q5m04xxa2kA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192095;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=W1t7YqKfVOqWHlTRQo9tkliHems0Qr8M2UQeGyfQhP0=;
	b=M9WOfZpGMhZTFHO/NaEkp5B6BKO2q4aUjH2jiBRdXKbZt5tsBa61C9yrHoB/tGcEQEQS
	 qglBu0P7KXJD5Uam33VtDXoD15w5Bog0HauWYs/UDTK6AtNhNQwQSDQ8jaCkNdJrxx3cG
	 KMakd7JnjgN+Q2UKO43kdqYgdXZikvmTaovl+w+vIDVNY/az5OchdhOJi2n08gqjB3qWe
	 vYhEBV8uzInalXXgMQVKv2b1xtgaJ5+SUEOLdTxTofRjthBS620ua14bsSD1r9WO6fw9Z
	 Aw76uusSg7zLikdyRAZrXAbe9DlsaEC4ZLUcWbSKsMsfbUNk8baQL2z+OPBUYaNqrlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s0OLFr9I;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 9CE9B606A31A;
	Wed,  2 Dec 2026 06:14:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9CE9B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s0OLFr9I
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=W1t7YqKfVOqWHlTRQo9tkliHems0Qr8M2U
	QeGyfQhP0=; b=s0OLFr9IO0mtiXBxBXSILcffw9oPpIYXtNHo+yKiiuwFRHsQUA
	zT55ZDiUD4V7j4IDKSDISQRaO76vmGcmjDYqAGXAjE1+Lj3b4tXdabD0JPDyKUda
	QOWv//9qWucoDbHIbnQXDK6MAbNa5+Ov5o26x4efgIiBrXzXVpAFNPANw=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzw2tw9r4SkbAQ--.420S7;
	Wed, 02 Dec 2026 14:14:45 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: dmitry.torokhov@gmail.com,
	hansg@kernel.org
Cc: linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	robh@kernel.org,
	krzk+dt@kernel.org,
	conor+dt@kernel.org,
	konrad.dybcio@oss.qualcomm.com,
	kholk11@gmail.com,
	gchan9527@gmail.com
Subject: [PATCH v4 6/7] dt-bindings: input: novatek,nvt-ts - add the NT36536 compatible
Date: Wed,  2 Dec 2026 14:14:13 +0800
Message-ID: <20261202061414.548247-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202061414.548247-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202061414.548247-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJzw2tw9r4SkbAQ--.420S7
X-Coremail-Antispam: 1UD129KBjvdXoW7JF47Xr1xAFWfWw4rJFWxXrb_yoWkAFc_Wr
	WxAF1kuwn8tFs2gan0vw43Ar9rZF4jvryxA345XwsYy34xCrZxJa9xK34rArWxGF43Z3Wk
	W3s3WrZagw47CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVW0oVCq3wA2z4x0Y4vEx4A2
	jsIEc7CjxVAFwI0_GcCE3s1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqx4xG64xvF2IEw4
	CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_Jr0_Jr4lYx0Ex4A2jsIE14v26r1j6r4UMcvj
	eVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwACI402YVCY1x02628vn2kIc2xKxw
	CY1x0262kKe7AKxVWUtVW8ZwCF04k20xvY0x0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8
	JwC20s026c02F40E14v26r1j6r18MI8I3I0E7480Y4vE14v26r106r1rMI8E67AF67kF1V
	AFwI0_Jw0_GFylIxkGc2Ij64vIr41lIxAIcVC0I7IYx2IY67AKxVWUCVW8JwCI42IY6xII
	jxv20xvEc7CjxVAFwI0_Cr0_Gr1UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I
	8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2Kfnx
	nUUI43ZEXa7IU82FAJUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAqsJ

The NT36536 uses the same register space and SPI framing as the parts
already described here, it just reports a different touch packet layout.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml    | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml b/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
index f1992c1fb76e1..4b6b05397fee3 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
@@ -17,6 +17,7 @@ properties:
   compatible:
     enum:
       - novatek,nt11205-ts
+      - novatek,nt36536-ts
       - novatek,nt36672a-ts
 
   reg:

