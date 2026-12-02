Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796182865;
	b=TZFdRnfdcCJFO8E2Z9udgp3i+PVvnI0Qhx0UcVcVPmQRYPPdokER/Q11PCjJJ0x/EV2r
	 qU5DaTqL+RsuQ3d2p5ujGMZtiYM+Rl4AIBeUtySgWigDgrQYzA7qmReAdiwQaB+LRoOxH
	 GRNhgovJBQEV54oLzGgRAcJchfgr/t536vBL7zi2TmjRUyT6HvJMKHWu+uzQDhECD6izU
	 Mvpbdc0CEpGpgEww8MZ8GCrGxNCBNlwemYZXQfaPDgEB3IeXqY2dnwxXTsIAXzBDcFMym
	 aYrSR22Q/LNCHJrTy9XCT5CTYRtN7nIDHG6NblYLWF67rpInthFhjuWEL8FEoablqbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796182865;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=W1t7YqKfVOqWHlTRQo9tkliHems0Qr8M2UQeGyfQhP0=;
	b=1bJWuO7XrYLRTNUVMsk8UZ/0WwmNhbnbsT9HW3KiGhFeUVXQE+tloEkJ54VpzQt/1XmO
	 EORP/+Ux0Cwc+lWrNbdayKzTCItjJ/Yteb4BpyHG7gQC7Lyy9PrESJmFwHJ6McrP3Qy20
	 h0HkTr9FekB21pOL4IBc+pY14Ha3HmH7m/qtf5shonndLw7ispwuq0GNHSPS2Z53C+skW
	 zRxj/Py0tXSb8qXtnS9rO2ERg2DHZ4csHgXeIC4o+Z24fexRUbzqq/DHRG/KdU9R3mZ46
	 SC9iQdYKDhuLHSSHjTkPQ5pYHdXwSkvUcJxlj2PbZ22BUPe1+iTmFvE0G0wPl8/qHKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b="ZuK/XfFd";
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 371BC606A332;
	Wed,  2 Dec 2026 03:41:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 371BC606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=ZuK/XfFd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=W1t7YqKfVOqWHlTRQo9tkliHems0Qr8M2U
	QeGyfQhP0=; b=ZuK/XfFdSDDFwsVXqJ7NQ1fdUsHe0u5hoCypurTjuyTriTI9ML
	db4IGCfpeLwDRy2zejtLwL6WglNP5WB9xcg6GGgFi44nDYIdszeZRsdCri0fzJw6
	FYmuEroNz8AcMWeoXY6U4SIM+OPOdZGfpQnWLC0iRuBSaqFjBKfll7WMo=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXo0cnkw9r92saAQ--.312S7;
	Wed, 02 Dec 2026 11:40:58 +0800 (CST)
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
Subject: [PATCH v3 6/7] dt-bindings: input: novatek,nvt-ts - add the NT36536 compatible
Date: Wed,  2 Dec 2026 11:40:22 +0800
Message-ID: <20261202034023.1744045-6-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261202034023.1744045-1-xiaqinghuan@mail.ustc.edu.cn>
References: <20261202034023.1744045-1-xiaqinghuan@mail.ustc.edu.cn>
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
X-CM-TRANSID:3pYKCgAXo0cnkw9r92saAQ--.312S7
X-Coremail-Antispam: 1UD129KBjvdXoW7JF47Xr1xAFWfWw4rJFWxXrb_yoWkAFc_Wr
	WxAF1kuwn8tFs2gan0vw43Ar9rZF4jvryxA345XwsYy34xCrZxJa9xK34rArWxGF43Z3Wk
	W3s3WrZagw47CjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbkxYjsxI4VWxJwAYFVCjjxCrM7AC8VAFwI0_Wr0E3s1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l82xGYIkIc2x26280x7
	IE14v26r126s0DM28IrcIa0xkI8VCY1x0267AKxVW5JVCq3wA2ocxC64kIII0Yj41l84x0
	c7CEw4AK67xGY2AK021l84ACjcxK6xIIjxv20xvE14v26w1j6s0DM28EF7xvwVC0I7IYx2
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
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKIDYAAisB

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

