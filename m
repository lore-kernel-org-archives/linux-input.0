Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796173560;
	b=vu1hLGfIyG12yU+pNktYjl+3kDAigdw0Ni9M8imUYAdFaseWYHTPH3QvTwdD1OuiRkK2
	 S8ViEutECn3dh6V+4lH3oHT4XcR4+t5DFfV4nnaD5vAKUyHpsprJvenb7mOkvIjIHNiHa
	 iAR485HK7f9CswF8CFXB5mICeBR2vnStJm4k4qX/0u685lkJjrrKguvQda4omewD3T3b1
	 Nc1VvL6nxynrE5UW9uaHGvDvZnXKsidMJU9ohsHleRnrui8tVKenOJWUJTW0a4wsuS/by
	 nB7kRPQRH9Hz/G2LMRHjtJoxsSsVegFTEvaDwN6p3z6t9t5GxwbK+9SUj2LOrAxgc5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796173560;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=z0xoZEfLFBS1MrqJmugjKSkStWy043qDouxjrvYuOIE=;
	b=nOUgrNnFkrwj3mRjPgFPQdfvxYklL0zl3sHxKeXhCZk/VZI0w6KZddqIt1bEk8l5BJeN
	 r8AF3S8EpVtR0Uik/BQxMazkSVr/A+Q2e0cndCUDHipTAhR05zSA1xPeuw9PYDMcE85tf
	 VTcOlHUQ2a9UAePTa370MrqpRqoWgQSSJWIleQaVI7cW2q3+PcBhF8TBJdLXXKrKZUdwt
	 6egO8b13XrYcs4b4Sk4+tvrW+8DkQqiO860xQbPAwdD8vBexbVEgvUtJtligAFCSq44h/
	 //RBIVaVf1sp5uH7UiV4eqFQ2hZjM6PZwC4uDt845npc9sUIZLkAF0P6gvhEhtXjFIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=d9dXUcCG;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 53C1D606A6AC;
	Wed,  2 Dec 2026 01:05:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53C1D606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=d9dXUcCG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=z0xoZEfLFBS1MrqJmugjKSkStWy043qDou
	xjrvYuOIE=; b=d9dXUcCG1GB2aNFXPNfmxb2nTEPqOY484hTelBQwAPXTkO/iKu
	pzJcdc3gy6BF1TdPvIUlqbx/QcS//ZMrgCClv8K6Dp8ETmYHfpk0cMvjHO9vOCS6
	yDhc06TazssrAyT55a9bZk2jq/DcCFqnX81TbqE0oz7O0vqdUjrYqFe/k=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXo0fmbg9rY6QZAQ--.17S7;
	Wed, 02 Dec 2026 09:05:56 +0800 (CST)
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
Subject: [PATCH v2 6/7] dt-bindings: input: novatek,nvt-ts - add the NT36536 compatible
Date: Wed,  2 Dec 2026 09:05:41 +0800
Message-ID: <20261202010542.2508257-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202010542.2508257-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202010542.2508257-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXo0fmbg9rY6QZAQ--.17S7
X-Coremail-Antispam: 1UD129KBjvdXoW7JF47Xr1xAFWfWw45Kry8Zrb_yoWfXrX_XF
	WxAF1kurn8tF4fKan0vwsxArnrZF4UZr97Awn8JrsYy34xCrZxJa9xG348ArW7GFW3u3Wk
	Was3WrWvqwsrGjkaLaAFLSUrUUUUbb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkAYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26F1j6w1UM28EF7xvwVC0I7IYx2
	IY6xkF7I0E14v26r4UJVWxJr1l84ACjcxK6I8E87Iv67AKxVWxJr0_GcWl84ACjcxK6I8E
	87Iv6xkF7I0E14v26F4UJVW0owAS0I0E0xvYzxvE52x082IY62kv0487Mc02F40EFcxC0V
	AKzVAqx4xG6I80ewAv7VC0I7IYx2IY67AKxVWUJVWUGwAv7VC2z280aVAFwI0_Jr0_Gr1l
	Ox8S6xCaFVCjc4AY6r1j6r4UM4x0Y48IcxkI7VAKI48JM4IIrI8v6xkF7I0E8cxan2IY04
	v7MxkF7I0En4kS14v26r4a6rW5MxAIw28IcxkI7VAKI48JMxC20s026xCaFVCjc4AY6r1j
	6r4UMI8I3I0E5I8CrVAFwI0_Jr0_Jr4lx2IqxVCjr7xvwVAFwI0_JrI_JrWlx4CE17CEb7
	AF67AKxVWUtVW8ZwCIc40Y0x0EwIxGrwCI42IY6xIIjxv20xvE14v26r1I6r4UMIIF0xvE
	2Ix0cI8IcVCY1x0267AKxVWxJVW8Jr1lIxAIcVCF04k26cxKx2IYs7xG6r1j6r1xMIIF0x
	vEx4A2jsIE14v26r4j6F4UMIIF0xvEx4A2jsIEc7CjxVAFwI0_Gr1j6F4UJbIYCTnIWIev
	Ja73UjIFyTuYvjxUVHqcUUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAXs0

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

