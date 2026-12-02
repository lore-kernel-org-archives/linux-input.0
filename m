Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796192084;
	b=dt5ESxSeiWd3FY6qxeBgagVzipWWzzUljeaK6s2w5XHYmBpauyF6Un7a/RTVREH5sVNd
	 Epupo+6b98xCrJ68oe/BXSohtA0vNm9Iaxp5F2AY2xWLDhnpecEDlgpxYCV6/PomyG54I
	 0/KLgDoaty0FL8PW+X93/XQV6EqQz7IhlxjEASTKPjh74qMBloeDJV11PbHCj2J4kJ6US
	 4EhApeTItZKkveK7AQ3zd23DNTk3rr6VznVwxoU1jQX76SRvOgLuuStYNwHqUg1oZ8zW+
	 BapV/8pZI5ZUwCF1TxLosvSAkn5hlisvZSyKqdIGFNvO/+kP6JTXvYtGkcLydpeg1yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796192084;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=Ot90+zqkVwvtS+DmfFdpBgreG/An5AwwVxF70EibJrQ=;
	b=J3TozIIRuY9niGdJeoNkuBG1afPPAxVrWW+XxQ/uDP6Iz+lCHM7bRY/YL4W4E/p7K8ih
	 XA35D2ceVQJq3SoMFFBDNdHBZsg0B+Lx7fBefR7IEw14OZ+Jrr4VntCQ10BNnwH/O13Kb
	 h6iZMpBgyXQL30ypInQDLo1KafH0TGtCFYig9YF06Iradw6IXuWCoZh5VhhNEwP/9O6RJ
	 fMYO59R2TsaI86k1PqamQsLdm1f0oos+0OvRhhpJ62bzuaGNnnnEvtY5hpbOJXjbViiej
	 oSjUzF4kh294+hxqPbQHyrMHEALHGAq8KbcZANu+m5fcPPZNZBhfdDJ1UXK1xBizhHw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="s/E2KJG3";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 98E1F606A690;
	Wed,  2 Dec 2026 06:14:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98E1F606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=s/E2KJG3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=Ot90+zqkVwvtS+DmfFdpBgreG/An5AwwVx
	F70EibJrQ=; b=s/E2KJG3RGw+XZhIPghxiGVnX9yE5npnKFHfKnn9vrZgP2f5Wx
	xRlVvGWHu7iOA5fEYkk8pn404hBZ7JIvC7qE8UVDukvVkhHrnQqetWl70t7bKxXc
	ymd2M9PZLCGPrg9W42vhLdOh29qgPJTYJWW2em+5sFcjwp0ZnOZ989AxA=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgCnJzw2tw9r4SkbAQ--.420S5;
	Wed, 02 Dec 2026 14:14:36 +0800 (CST)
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
Subject: [PATCH v4 4/7] dt-bindings: input: novatek,nvt-ts - allow SPI wiring
Date: Wed,  2 Dec 2026 14:14:11 +0800
Message-ID: <20261202061414.548247-4-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgCnJzw2tw9r4SkbAQ--.420S5
X-Coremail-Antispam: 1UD129KBjvJXoW7Cw48WFW8AF43tryxAw15XFb_yoW8Cr4fpF
	s8Cr43KF4DXw1fKw4Sqa4vk3W5AFWxJry5KF9xtr18Gwn09FsYvr4SyFn5WF1rJrZ7ZF13
	KrWv934fKwnxAaUanT9S1TB71UUUUU7qnTZGkaVYY2UrUUUUjbIjqfuFe4nvWSU5nxnvy2
	9KBjDU0xBIdaVrnRJUUUPCb7Iv0xC_Cr1lb4IE77IF4wAFF20E14v26rWj6s0DM7CY07I2
	0VC2zVCF04k26cxKx2IYs7xG6rWj6s0DM7CIcVAFz4kK6r1j6r18M28IrcIa0xkI8VA2jI
	8067AKxVWUWwA2048vs2IY020Ec7CjxVAFwI0_Xr0E3s1l8cAvFVAK0II2c7xJM28CjxkF
	64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0cI8IcV
	CY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I8E87Iv
	6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI64kE6c
	02F40Ex7xfMcIj6xIIjxv20xvE14v26r1j6r18McIj6I8E87Iv67AKxVWUJVW8JwAm72CE
	4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkIwI1lc7
	CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr0_Gr1l
	x2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY17CE14
	v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcVC0I7IY
	x2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY6I8E87
	Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26r4UJVWxJrUvcSsGvfC2KfnxnUUI
	43ZEXa7IU8wjjDUUUUU==
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAosL

The controllers described by this binding can be connected over SPI as well
as over I2C, so reference spi-peripheral-props.yaml and add a SPI example.

The compatible strings are unchanged: the bus is implied by the node the
touchscreen is a child of.

Signed-off-by: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
---

*** AI-assistance disclosure ***
This patch was prepared with the help of an LLM coding assistant.  The
author reviewed every line, checked every quoted claim against the tree,
and ran the gates quoted in the cover letter; the design decisions and
any errors are the author's.

 .../input/touchscreen/novatek,nvt-ts.yaml     | 21 +++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml b/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
index bd6a60486d1f1..f1992c1fb76e1 100644
--- a/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
+++ b/Documentation/devicetree/bindings/input/touchscreen/novatek,nvt-ts.yaml
@@ -11,6 +11,7 @@ maintainers:
 
 allOf:
   - $ref: touchscreen.yaml#
+  - $ref: /schemas/spi/spi-peripheral-props.yaml#
 
 properties:
   compatible:
@@ -59,4 +60,24 @@ examples:
         };
     };
 
+  - |
+    #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    spi {
+        #address-cells = <1>;
+        #size-cells = <0>;
+
+        touchscreen@0 {
+            compatible = "novatek,nt36672a-ts";
+            reg = <0>;
+            spi-max-frequency = <4000000>;
+            interrupts-extended = <&tlmm 31 IRQ_TYPE_EDGE_RISING>;
+            reset-gpios = <&tlmm 32 GPIO_ACTIVE_LOW>;
+            vcc-supply = <&vreg_l22a_2p85>;
+            iovcc-supply = <&vreg_l14a_1p8>;
+            touchscreen-size-x = <1080>;
+            touchscreen-size-y = <2246>;
+        };
+    };
+
 ...

