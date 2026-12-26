Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798322788;
	b=TjfCmYEPmZ8c45LURg9KpTGkU04mAWmgesHl1YDmj9Jfgi9RlNN4WsaxNswtw+f9s15/
	 97/aIZemUghAzSGqKjJbXryX3O9qLCi2RrGgIkq67SrDUK4d8CaD+Yq92XXSEa5fPMCCO
	 AxqhcRJJ8hkOZyIMRrrN4+FI6d3ILRDXHeZPLMvH5YVBLVU6v2D4TEMV7Rfxjc9qwphk4
	 qlcdyyMcWHUlk3/KORTBwu/81yHTZCvJBMqk1kLXswTbIsPAjMi9o2vAvX2fmtenFLcjV
	 oG0oZ7ekRwNpGGDib99CSN3/ElVL8vAiHvDx3B3RymdUjSDUdC+XvKXvWLAnIqdxrtQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322788;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=ndordAwNCG3B4AtN5Uf5f91Lj227jGGW/+5Qa7QhOJE=;
	b=VESV+eWPCKfT5DLgGkhXBxXnBSADhKOUU6RcZRxJuiWsjDp+DVpUEozDCk3+7prV4NS6
	 6/IvZoX+vJiLytC0ctH8mVy/I+QfFOQ6ch5lem70VxynUr1H4klabIgAv1Xx+nA6mMdCE
	 rxJxwuq7agQlJ1MR246JPIUw+KT2CXdt0vqsRxVsdejO/ShXmTWO3Kk6Z7rR8NipcN1Ke
	 T0deGniOn2SsMbnqk0j+38jyg8oYAozdvR10z+Y60JeyBJht5uXB/26Xxa/3pHmuzWEkc
	 ntRnj069UpI8kwJvnv2GuXVOtSy+GgPP8Dw9TSkkuckZ2jmpRETclhEQ34ddRngIzbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=niZ+WYhW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.11
Received: from sender6-op-o11.zoho.com (sender6-op-o11.zoho.com [165.173.180.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD615606A31A;
	Sat, 26 Dec 2026 22:06:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD615606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=niZ+WYhW
ARC-Seal: i=1; a=rsa-sha256; t=1798322777; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=CNdgiOshdhYMwkF31SruTtJdAu/ZZjfMs9OXpAmuZfvMkatnY0Uz9DbuN0IwzwBR7qLaMWbsFYKmKM12UNem0PV0WCKyr31KmZFsIxA1xkOwNkbOwRo3Tr6EhkVI1v1vh4pelHwToxd1S8huhdMns7+b761ESLEZQpKtp4nbq5M=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798322777; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=ndordAwNCG3B4AtN5Uf5f91Lj227jGGW/+5Qa7QhOJE=; 
	b=DQwH0QrJgyyaLxcyeCEdFEv1O/apgOrfo4qfWfF3EKqblNRyvxMf99f5EADJ12fmk4F04K/6y4Vlw4Q7GS4oI3ZHSfxJY4yzyCEcsplekHduf/pSVMjMGoACuISk+SrUsk6TQA43i6lLmZRynD6lhsa3EYfwZIDoZG8ziq6jTNc=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=niZ+WYhWaB3Ip38jxHs11zR16W0L4WzBMs7BInN5mZXYaSsnb7QihlMT4vVr/nXaiH/kEi8YWau1EQR8WgHXYj46oLyAekVpQZ6668ikX65EHcVoPupIwfAHksLOdIX82u4ybddfgFfXrVrDMwMOg70ijOdxabthzlR9+l90d8rUgTIPoseUWWk1WGmbYw70Qyj0fhGFBTGCAnFFDmniHOnVJBTg8CQ21BMBgQoOEZZRKZS7GKrstpAgl5lhV/FSWy1J4Jrf6E1ts5dKriF7/lBHshz8cuy1aYYE4TTSAc3zp+Qk4mN8jMDE9hhx0r2L7+GhHgZJ2Tuc+7t3hHPttg==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=ndordAwNCG3B4AtN5Uf5f91Lj227jGGW/+5Qa7QhOJE=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798322774917506.12640227693703;
	Sat, 26 Dec 2026 14:06:14 -0800 (PST)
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
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 0/3] platform/x86: Yoga Book headset detection and
 haptics
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, 
 i@rong.moe, linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 06:06:09 +0800
Message-Id: <179832276995.25444.17715934455009571104.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Maurizio,

Thanks for working on this.

On Fri, 25 Dec 2026 00:29:32 +0100, Maurizio Casciano wrote:
> The Windows Yoga Book YB1-X91F/L needs a TS3A227E headset detector
> and actuator properties for two DRV2604 devices enumerated by ACPI.
> The companion ASoC series uses the headset detector.
> 
> Please supersede v6.
> https://lore.kernel.org/r/20261224213413.404893-1-mauriziocasciano7@gmail.com/
> 
> Changes since v6

The changelog should cover all previous revisions (including links to
them).

> 
> - Keep the two x86-android-tablets patches unchanged.
> - Track GPIO provider references by client device pointer. A new
>   client can reuse the name before the old removal notification.
>   The old client now drops only its own reference.
> - Initialize the software node at its declaration.
> 
> I tested both series together on a YB1-X91L running a local
> Linux 7.4 build. Both devices bound to the stock drv260x driver.
> Before and after s2idle both reported status 0xc0 with GO clear,
> rated voltage code 0x51 and overdrive clamp 0x90. The two
> calibration results were unchanged across suspend.
> 
> I tested client removal, overlapping clients with the same name
> and provider references with simulated devices in QEMU. I did
> not repeat tactile tests with this revision or test the X91F.
> 
> Sashiko flagged issues in the previous revision. OpenAI Codex assisted
> with analysis, implementation, testing and patch descriptions.
> 
> Base commit 47c288728a64eb14e1a8f739bcb6309dcb0173e7

Please learn how to generate and write a cover lever properly. Add
`--cover-letter' and `--base=auto/<commit>' if you use git-format-patch,
or adopt b4, which manages all sorts of things, into your workflow.

See https://msgid.link/20261218-lwmi-fan-pwm-v2-0-f2546bdfa010@rong.moe
for an example.

-- 
Thanks,
Rong

