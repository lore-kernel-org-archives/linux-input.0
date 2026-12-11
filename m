Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.209.10.32
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797022563;
	b=vxFvfr3OE7Grn2/L4V3O9CFz83gZZ0hnWaD7xti3LvauJiNuTgir7ChpoCdZjNIs+jFY
	 4KwGyoSp4ZuNzM0a24Y9oTSSR75jnllw3ka00Di8VCHSmlvsOh/fyDgG1+VrfoDBRhk+U
	 QcZ5KJlK7qF53m2WpnOmcL8H2mKPsPfkPB9c20EwNiyS+/DDMi5S1YfTPYkIbFfdNrmf5
	 5sae53v+70AJl3k68pj/M9iDmxj0oNxxh6AzH+0WV0HsJJzYP9CBiViusknrO1Er0hVn7
	 SdMDGzP+ae9rxuxAOuAG0+7+bER/d/17Fqk+Be7jllN3YuxMmNH3yCErSfv5M3hpyYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797022563;
	h=DMARC-Filter:Received:x-libjamoibt:DKIM-Signature:X-Hornet-Cause:
	 X-Hornet-Score:X-Hornet-Verdict:X-CNFS-Analysis:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CMAE-Envelope;
	bh=jXKbDpn83cco6ZyEdjnF3hIjzHz6doqMAkkvLULP/9s=;
	b=E5rD0zIpbx4CP00RJyzS7gPwQT37aClSNtpBzpSZ/KrCA12eXrzsn+TSRPj9IVAZjkpe
	 UF2yWLLs/3UPV7zcGyhU/Zl4dPSIIDWL6h0MQ2RLLyhcYP6HuQtPpX4y1CunrleS/pz5h
	 9XgzUsCMWrXsXmtbicp0PAoBoJeo3cK99GFFBUCVGm9CZWvV6SEb7/igOgTMWNApKRIIe
	 4WhZLbHJ9heH0irwkDRSCd6GCLcMMRyrV3nWkEOaF7zbRPuX9nGHEHgZobctc4wleb4e8
	 MSJwbcEjX5MMMebkGRDc3snrOkgsRt43pLCVCt+/JWwOppTLEzhntQaI1GKWDNTtqwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=libero.it;
	spf=pass smtp.mailfrom=libero.it;
	dkim=pass header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b="rweUdC/3";
	arc=none smtp.remote-ip=213.209.10.32
Received: from libero.it (smtp-32.italiaonline.it [213.209.10.32])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 823D5606A31A
	for <linux-input@vger.kernel.org>; Fri, 11 Dec 2026 20:56:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 823D5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=libero.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=libero.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=libero.it header.i=@libero.it header.a=rsa-sha256 header.s=s2021 header.b=rweUdC/3
Received: from SteamGame ([212.24.26.3])
	by smtp-32.iol.local with ESMTPA
	id c7eUxcsimpOX7c7eqxUOtk; Fri, 11 Dec 2026 21:56:00 +0100
x-libjamoibt: 1601
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=libero.it; s=s2021;
	t=1797022560; bh=jXKbDpn83cco6ZyEdjnF3hIjzHz6doqMAkkvLULP/9s=;
	h=From;
	b=rweUdC/3UzVP98cluvzssK4sxCXECRJScZ3twZ1UeOcd6jjlaJuwbdP385hC8krSp
	 t45m5WWhX7/AUNv9anmF+rFU2WVGUluajnMp85w+PddsOCAlxIUQ7jnhyyZQFqeg+K
	 9wU8+vWOuaukXFomFBnd36tgxspZ0ZwjUPeJWWgbgahAsJWGZ6R2aa6XpjG8I5Y+ZD
	 Z1bqaszb8ZVDhEB3ZFhmXcSuUXGoLlb7Rp47of1wBzhv8eIeFi6s50s0rzwz3Xl90G
	 w2e680eL6tABve6TBw37UqqIAHcor21aSl770F8s9Fvrp6VRCk6ok2MMAudoSfYEsV
	 jXHgc3tIlyMwA==
X-Hornet-Cause: gggruggvucftvghtrhhoucdtuddrgeefjedrtddugdduuddtvdduucdltddurdegfeeirddtvddmucetufdoteggodetrfdotffvucfrrhhofhhilhgvmecukffvtefnkfetqffpnffkpffgpdfqfgfvnecuuegrihhlohhuthemuceftddtnecunecujfgurhephffvvefufffkofgjfhgggfestdekredtredttdenucfhrhhomheptehlvghsshgrnhgurhhoucfvuhhrnhgrthhurhhiuceorghlvghsshgrnhgurhhothhurhhnrghtuhhriheslhhisggvrhhordhitheqnecuggftrfgrthhtvghrnhepgefgtdeggefhieehieeiffdtgefffefhteevieeghfevkeetfeeuvddvgefgvedunecukfhppedvuddvrddvgedrvdeirdefnecuvehluhhsthgvrhfuihiivgeptdenucfrrghrrghmpehinhgvthepvdduvddrvdegrddviedrfedphhgvlhhopefuthgvrghmifgrmhgvpdhmrghilhhfrhhomheprghlvghsshgrnhgurhhothhurhhnrghtuhhriheslhhisggvrhhordhithdpoffvtefjohhsthepshhmthhpqdefvddrihholhdrlhhotggrlhdpmhhouggvpehsmhhtphhouhhtpdhnsggprhgtphhtthhopeehpdhgvghokffrpefkvfdprhgtphhtthhopehtohhmrghsiidrphgrkhhulhgrrdhofhhitghjrghlnhihsehgmhgrihhlrdgtohhmpdhrtghpthhtohepjhhikhhosheskhgvrhhnvghlrdhorhhgpdhrtghpthhtohepsggvnhhtihhssheskhgvrhhnvghlrdhorhhgpdhrtghpthhtohepohhlvg
X-Hornet-Score: 0
X-Hornet-Verdict: clean
X-CNFS-Analysis: v=2.4 cv=ccXiaHDM c=1 sm=1 tr=0 ts=6b1c6360 cx=a_exe
 a=YI0wLCxogft6gwSgME9GDQ==:117 a=YI0wLCxogft6gwSgME9GDQ==:17
 a=N5xuxp4kJb9ROyZ4tqAA:9
From: Alessandro Turnaturi <alessandroturnaturi@libero.it>
To: tomasz.pakula.oficjalny@gmail.com
Cc: jikos@kernel.org,
	bentiss@kernel.org,
	oleg@makarenk.ooo,
	linux-input@vger.kernel.org
Subject: Re: [PATCH] HID: universal-pidff: Add PXN VD10 Direct Drive wheelbase
Date: Fri, 11 Dec 2026 21:55:30 +0100
Message-ID: <20261211205530.815332-1-alessandroturnaturi@libero.it>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261211203802.814012-1-alessandroturnaturi@libero.it>
References: <20261211203802.814012-1-alessandroturnaturi@libero.it>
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
X-CMAE-Envelope: MS4xfJRjCl9z+Yw2dg5HKgSxoeDb8MU1j+gcig6M0eL4N3TB04fdktag/QRVyCmUpJjZw1BjO1MZemfOTMzanaZbsiNijxhrJfMJTy31mNCOoyWQZHNHDuAO
 RuM8kCxa2pibJdhHvJoC5qq88eGPCrBZOFBJzoewB2Fk8ZpYM5QzPWbwE2FRPqaIqKs1GfSRNcxw5mwHDIYc3lRIF8g/g1MZg4FMpqjSsubhTmk6O0LR9a3d
 mocrDOXEQSOznU9TYNQSDHOtPEFdXrqA4UJ8uR3ZxyBlsN9IsaIc6Osbtetky/V5fsj/+Z0Q6SkjbxWsds7F229jwgmc4WzLz0ZEidityf0=

> You don't need to keep reposting the patch. It will be included.
>
> Moreover, are you sure all the quirks are necessary?

Thank you for including it!

I tested the PXN VD10 without HID_PIDFF_QUIRK_FIX_CONDITIONAL_DIRECTION
using fftest, and conditional effects (spring/damper) behave properly
with the default direction, so no quirks are needed at all.

Thanks again!
