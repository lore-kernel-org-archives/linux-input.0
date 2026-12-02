Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.38.64.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796224729;
	b=Z7bZ8SxNBjokECfNsuVSSXN5z+pavMx+oRVE/GtTO3y5M/7KNxMjdKRA95cB2o2LPPIT
	 D+fwPeEVAaERI43CdipO9CvRA9IitTa3WDaYCM8IZc+2DYAZvNl+wRIMUPERdABy7SPNC
	 YmygQCUKFyR/n/RWN6p/wmtNfZOBRBryzTWzW+xhURoVl+zKBvb/m4zF52Afrsuujy+kt
	 b5kqhtwVZgR1hRJBxz1mV4J61vO9WVWXNUvoL2EGDHD14FW8jAkdR9ItwzFnE+Pl9hqLv
	 dnEi2erdFLNl8C4MBY+jOui+wy8bWB0ABWxhJ5lGoC8wLb3UcI2lMOZy+NJytiH74JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796224729;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-Coremail-Antispam:
	 X-CM-SenderInfo;
	bh=cggN8tudyiMpWp6rEu+/nARvv9t1cJCGpcejymUciAo=;
	b=Z2WaEPyZxwZRX1pXcjZ7L3ZmPe6ouYYoexfsLfbaGTjcQFBPkgyvIywhyRCHtNju0oWZ
	 O9UHb61+Fua/g30sP4JuXbMcOBWMOYmbeEntEGwdD7q1N6RRqvToEYVuc7w99zkQRIGct
	 PljMzN723vZXWfeU2SzKsbgdbN8XwgcXqSVw4hdF7wn9lsFgFF+qiEJXITJH9pJKncW0F
	 7Ts74ZSzVcYZLeAuE3YKLl9MQXLymXbMLVr1JVOyKyaUTBeUAe4uBnR1GE7UKRRWefFX2
	 ypPGv5GpYYd2evZg3Gha94ghY3k22rTBeb0AfzIJJR6qYGb6NPlH8iAWk6TY/bemQkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.ustc.edu.cn;
	spf=pass smtp.mailfrom=mail.ustc.edu.cn;
	dkim=pass header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JV6VAgro;
	arc=none smtp.remote-ip=202.38.64.46
Received: from ustc.edu.cn (smtp.ustc.edu.cn [202.38.64.46])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 490AB606A31A;
	Wed,  2 Dec 2026 15:18:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 490AB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.ustc.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=mail.ustc.edu.cn header.i=@mail.ustc.edu.cn header.a=rsa-sha256 header.s=dkim header.b=JV6VAgro
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=mail.ustc.edu.cn; s=dkim; h=Received:From:To:Cc:Subject:Date:
	Message-ID:In-Reply-To:References:MIME-Version:
	Content-Transfer-Encoding; bh=cggN8tudyiMpWp6rEu+/nARvv9t1cJCGpc
	ejymUciAo=; b=JV6VAgrozWgc2vnasNAfwVja6aSaW4oj48iDuvwxtxplnwL7Xw
	RVBGxlUuAss2Jl7wEt7M1drGdpCyxc/m9KUckJkFTJPKNXHOIQ24jClJlIaWgiZg
	aNHtWCFnzKjFTSZpr65iZ7tKK19q1p4wjfVL6FLC215g9Qmtro11yLeJs=
Received: from xuqianhui.tail7a2807.ts.net (unknown [114.214.184.233])
	by mailimap2024 (Coremail) with SMTP id 3pYKCgAXkjbRNhBrBawdAQ--.1275S2;
	Wed, 02 Dec 2026 23:18:41 +0800 (CST)
From: Qianhui Xu <xiaqinghuan@mail.ustc.edu.cn>
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: Dmitry Torokhov <dmitry.torokhov@gmail.com>,
	Hans de Goede <hansg@kernel.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
	linux-input@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v5 1/7] Input: novatek-nvt-ts - add transport ops abstraction
Date: Wed,  2 Dec 2026 23:18:41 +0800
Message-ID: <20261202151841.700519-1-xiaqinghuan@mail.ustc.edu.cn>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <f85b712f-fd3d-4637-9734-459cc23a020f@kernel.org>
References: <20261202091015.4003538-1-xiaqinghuan@mail.ustc.edu.cn> <f85b712f-fd3d-4637-9734-459cc23a020f@kernel.org>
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
X-CM-TRANSID:3pYKCgAXkjbRNhBrBawdAQ--.1275S2
X-Coremail-Antispam: 1UD129KBjvdXoW7Jw43ArWxAw4rtFWDGFy8Krg_yoWDurcE93
	4DJa4fJ3Wqya109F48Xr4YkrWSga4UtrZrtFWDXw12kry8Grs5Za4qgrs3JF1fXrs8C3ZF
	yF4Yva48ZF13WjkaLaAFLSUrUUUUjb8apTn2vfkv8UJUUUU8Yxn0WfASr-VFAUDa7-sFnT
	9fnUUIcSsGvfJTRUUUbVxYjsxI4VWDJwAYFVCjjxCrM7AC8VAFwI0_Gr0_Xr1l1xkIjI8I
	6I8E6xAIw20EY4v20xvaj40_Wr0E3s1l1IIY67AEw4v_Jr0_Jr4l8cAvFVAK0II2c7xJM2
	8CjxkF64kEwVA0rcxSw2x7M28EF7xvwVC0I7IYx2IY67AKxVW7JVWDJwA2z4x0Y4vE2Ix0
	cI8IcVCY1x0267AKxVW8Jr0_Cr1UM28EF7xvwVC2z280aVAFwI0_GcCE3s1l84ACjcxK6I
	8E87Iv6xkF7I0E14v26rxl6s0DM2AIxVAIcxkEcVAq07x20xvEncxIr21l5I8CrVACY4xI
	64kE6c02F40Ex7xfMcIj6xIIjxv20xvE14v26r106r15McIj6I8E87Iv67AKxVW8JVWxJw
	Am72CE4IkC6x0Yz7v_Jr0_Gr1lF7xvr2IYc2Ij64vIr41lFIxGxcIEc7CjxVA2Y2ka0xkI
	wI1lc7CjxVAaw2AFwI0_Jw0_GFyl42xK82IYc2Ij64vIr41l4I8I3I0E4IkC6x0Yz7v_Jr
	0_Gr1lx2IqxVAqx4xG67AKxVWUJVWUGwC20s026x8GjcxK67AKxVWUGVWUWwC2zVAF1VAY
	17CE14v26r1q6r43MIIYrxkI7VAKI48JMIIF0xvE2Ix0cI8IcVAFwI0_Jr0_JF4lIxAIcV
	C0I7IYx2IY6xkF7I0E14v26r4j6F4UMIIF0xvE42xK8VAvwI8IcIk0rVWUJVWUCwCI42IY
	6I8E87Iv67AKxVW8JVWxJwCI42IY6I8E87Iv6xkF7I0E14v26F4UJVW0obIYCTnIWIevJa
	73UjIFyTuYvjxU2-txDUUUU
X-CM-SenderInfo: 50ld1x5qjk3t3q6ptxnoox23vfohv3gofq/1tbiAREJB2sPWKJcrgAQsi

Prepared with an LLM assistant; I verified every claim below.

You are right, five versions within one day was too fast; sorry
(today alone v3/v4/v5 went out at 03:40Z/06:14Z/09:10Z per my Sent
Items log).  I will stop the quick respins.  No v6 is queued; from
here on a new version only goes out with a substantive change.

DT side: I withdraw the two dt-bindings patches (4/7 and 6/7) and will
not resubmit them on their own.  They are still listed as "new" in the
DT queue (patchwork series 1229165, patches 15045554 and 15045556), so
if an explicit state marker is needed, tell me how you want it and I
will do that instead of another post.  Any bindings update will only
reappear together with the next driver-side version.

Before the next version I will, as local validation:
  1. run the series against the actual NT36536 panel on my board
     (probe, register access, and input events via evtest);
  2. run dt_binding_check/dtbs_check on the bindings patches;
and report both in the cover letter.  No timeline promised; the next
post comes when both are done.

