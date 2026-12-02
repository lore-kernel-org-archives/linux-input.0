Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796171557;
	b=TfQcg3IVjX8ALbGs2aTZfHluDL7qDkKNki9u9PFISyu2FpfyYwnjOgqzBeuIaWag2wWD
	 0PgxLsgAZMtO3FudaLElq/FbjyUU5eSHTUnEGGLjru064qV1Fr9/zBbFDKhnQrgcwGOsI
	 9w9iddXmz2RMNvG9jm7zfjosjpt5C7mAjYSRJ2qnw1py/Z6+Fu6ym57esTC7H+jwiTPBu
	 Q6J5rjSVw5rAsgpEIBq8CQc8vDCqVEjihzuQgQQnA+4i87DmyWIPGiJ1FC4Ji6YQcKhtA
	 c5RmyKrXSm4KfKbQgrHrTL+U6Yd8uO/unepXgw2ptf5CGpogtDacWEyH22w4j9V1bzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796171557;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=z0xoZEfLFBS1MrqJmugjKSkStWy043qDouxjrvYuOIE=;
	b=Hb4jIoOkASr2jp+3AY1Dx1uMID4+gkkPSy3HUnCcnRIxILoNmdly2w0IWvO+Y7zyJd0+
	 9dJKSt8wKLl/KFl14szdnPhC0NB/1uSXFTOM7qtdFaiDSoGjT5n4QW+N+RU9Grzj6NCxp
	 dCmzn1bcNUD36u6/D78n9FXYP9jB0SlJtPzhGNlkVOY/u4dRhc8gUMagg0qsPLdehThea
	 MKxvjI5trc7I7cZDfL35rvsJT/2wFGl26yp7NmYG/VoI1YzVGBfyKU6USDLOj8aPMjV8m
	 kD5LhrjI6s44iCN6VSDNyAJNOf1/tP7Rdi1SdxQsbNw39H2rP2fGazhrMLJW2Avn7hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iaObj2IS;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 06FCE606A31A;
	Wed,  2 Dec 2026 00:32:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06FCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=iaObj2IS
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=z0xoZEfLFBS1MrqJmugjKSkStWy043qDou
	xjrvYuOIE=; b=iaObj2ISBH9v97KTk6KEjmZ4iXVWs+YJzydJGREh4cVDI2/U1z
	RtJB9G0Jw6D7H5BuzkaxHZJa1g0VLulk2sQc48aqgASU6GqfhjSd+UyEdrDVHu6U
	LEPkHB60klHDPcRga0SdJBAeh/UIirepjD+okdeJYbi0RwfViSuRL17Ko=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S7;
	Wed, 02 Dec 2026 08:32:27 +0800 (CST)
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
Subject: [PATCH 6/7] dt-bindings: input: novatek,nvt-ts - add the NT36536 compatible
Date: Wed,  2 Dec 2026 08:31:58 +0800
Message-ID: <20261202003159.1321846-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202003159.1321846-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202003159.1321846-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgC3Q0j_Zg9rb3wZAQ--.2047S7
X-Coremail-Antispam: 1UD129KBjvdXoW7JF47Xr1xAFWfWw45Kry8Zrb_yoWfXrX_XF
	WxAF1kurn8tF4fKan0vwsxArnrZF4UZr97Awn8JrsYy34xCrZxJa9xG348ArW7GFW3u3Wk
	Was3WrWvqwsrGjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkkYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26ryj6F1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26F4j6r4UJwA2z4x0Y4vEx4A2jsIE14v26r4UJVWxJr1l84ACjcxK6I8E
	87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUGVWUXwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r1q6r43MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr0_Gr1UYxBIdaVFxhVj
	vjDU0xZFpf9x07UitxhUUUUU=
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAIsr

The NT36536 uses the same register space and SPI framing as the parts
already described here, it just reports a different touch packet layout.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---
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
-- 
2.53.0

