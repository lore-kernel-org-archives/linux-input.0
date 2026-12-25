Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798219282;
	b=XhRW3LXqCy4mZJZWf4gNxyrwyyvLNEgyXCUB3nxgidNu6HQlowlrJEeJKY+GGpuNse37
	 YjoowQOMwIZx0lCBf0doJ201BvjC3Ic+nTu2weTi0sy4Ni5ojM6entZOpgKLTCdOSgXiE
	 NRHBCJkRnQEl5TYTvfJXFcH2h8H577mEWZkYNxuKbqjtak8lKmTpKYEvtRI9lfmFESaDS
	 Zrdltu0C5Sy+bIpTagca6mYcQiVjgWm7ErxXVLhzQBHfArQCCHCrZ2812oP5B7aHqthu8
	 VNDhYMMWLksAaJ1czARgbyvUBv2nd9iqenBlCGkq9ANJatvWQJ95vmP67D0C/WNxZhg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798219282;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Message-ID:
	 In-Reply-To:References:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Importance:User-Agent:X-Mailer;
	bh=nlWnXUG0EDS7AZX0RS7n8wWnLbLSHDeSsphtMU/twZU=;
	b=2WIVzkrL7eJUm19i5PA1QIZwDR6pSKwutiN5/XjUT+N2Tz6+tnMhMbHUsh4JDe7Frq5q
	 BBaWcfJ+9wdjHDelFxBGA+KVs6GwU066OSwyTo6K3hmjnObrdG4k0hwFYaoDz8RerPBiw
	 juYGhlELOMD7E3H5jwL3jZbvVZ0TwPGB9xtVQYlhfpDoJ7IyVluRXp2JMXPWHZBYQhfzV
	 PNqbDzVpLvj9VGe4OHLNwBDtrUVx3xQjKy4Ov2G6+cGtELb3LdMDKHkpN3+JkKlBuLUE9
	 HgMPWl7LfeToCg+c1iuQYpEpxaSD8qIVbLtamGuYvqGS19wztJZSXAABj3tT3hs4CjQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lucianonery.dev;
	spf=pass smtp.mailfrom=lucianonery.dev;
	dkim=pass header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=D0tbrtqg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=136.143.169.13
Received: from sender-op-o13.zoho.eu (sender-op-o13.zoho.eu [136.143.169.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BB75606A31A;
	Fri, 25 Dec 2026 17:21:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BB75606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lucianonery.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lucianonery.dev header.i=@lucianonery.dev header.a=rsa-sha256 header.s=zmail header.b=D0tbrtqg
ARC-Seal: i=1; a=rsa-sha256; t=1798219261; cv=none; 
	d=zohomail.eu; s=zohoarc; 
	b=imkPTPHxUazGdot737Hu3B4z4OJ5Di6StS38dkRySwmebqK6iy6xVOPMAYypgu/fzBgts1ceNXajHo31/KIPOqrqhhmdxXhOHDjC5q9t3ZUnbauUXHE/0q+zI30pWWm+5gORz4YCzvXq7hEZ0o6U9ep8V3FJk5+rAeuWevA5HxA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.eu; s=zohoarc; 
	t=1798219261; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=nlWnXUG0EDS7AZX0RS7n8wWnLbLSHDeSsphtMU/twZU=; 
	b=Z+NAhrV3QdzUifX0mKnE6U6j1hwGSlZV9vF8aqHOTbXc1KROMSUJ+RI5gz4H5BjUcso3Um22qec5GXONORCr8XM6Qzs6jDkZfMFCYMZANRS7GsJD8GeHil5TNwneUdTTUBNL6lpTo8Rq6cAskxwe11AyoJqFElkqnRH6GJk8rOA=
ARC-Authentication-Results: i=1; mx.zohomail.eu;
	dkim=pass  header.i=lucianonery.dev;
	spf=pass  smtp.mailfrom=luciano@lucianonery.dev;
	dmarc=pass header.from=<luciano@lucianonery.dev>
DKIM-Signature: a=rsa-sha256; b=D0tbrtqgWGYQ3RjfWXYNODakHFgMN4i9UTGlhmTrXGMn9oHoO2v7lzUQOGKZtntDa617SigHIXVHpLptmyBlgzWqRknlst9rVwxb+x+b39jQrcfQDLRVLf7X8mD82VH+RdVSSBFpabn9oJpZxU13d2DKS33tNIRf9AUd5DX5iTI=; c=relaxed/relaxed; s=zmail; d=lucianonery.dev; v=1; bh=nlWnXUG0EDS7AZX0RS7n8wWnLbLSHDeSsphtMU/twZU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: from mail.zoho.eu by mx.zoho.eu
	with SMTP id 1798219260599407.1859875626774; Fri, 25 Dec 2026 18:21:00 +0100 (CET)
Date: Fri, 25 Dec 2026 18:21:00 +0100
From: Luciano Nery <luciano@lucianonery.dev>
To: "Linus Walleij" <linusw@kernel.org>
Cc: "dmitry.torokhov" <dmitry.torokhov@gmail.com>,
	"clamor95" <clamor95@gmail.com>,
	"linux-input" <linux-input@vger.kernel.org>,
	"linux-kernel" <linux-kernel@vger.kernel.org>,
	"stable" <stable@vger.kernel.org>
Message-ID: <1a2ae3862aa.739e9dba20734.13746003708494618@lucianonery.dev>
In-Reply-To: <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
References: <20261224102310.1983759-1-luciano@lucianonery.dev> <CAD++jLnH_-FHg2bPo9qkwffCj0Kz5KmWHTmVTi=hkNKTaiYKdA@mail.gmail.com>
Subject: Re: [PATCH] Input: isa1200 - accept a missing "pwms" property
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: 7bit
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail

 > Aw skip that stable tag, it's not *that* important... 
 >
 > Readers of the code will not understand this. Add a single line of comment 
 > above the if-clause like this: 
 >  
 > /* All these conditions mean: PWM is not available */ 

alright, i will be doing both in the v2, thanks for the review!

Luciano

