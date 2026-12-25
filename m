Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798190228;
	b=YitPjiTpuy66Uj+X7NDe9PnZnnm+01I8Vub5zSWBQM/6iCHG5zS2t1WWfpWS6npGbOtI
	 QfkApJdVFLGyI2PAvfuycbdSMcqyuufUbpKC3ilP7nryzRjjcytfQ4kCaPTNQ/teZwipX
	 jfFI7mZW9MhRNtHRgouxJmIi2E/DRvyTEUtpg9A/HiM1Q+oX8T+cPzj91gFjZ/0yMaQXd
	 0MCCGxFbJqTv97ulbBV1+WI0RFHEn3PUCQqn8tyCPRm1aqXQ5rcFcmoW7Xb//mZjPsQEg
	 3VHfDKR3KHx5NVNFbb3RELDxKrI4CZQX1JS06/Cvl06GxABph4fZZKXDVuGCgqqE1lA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798190228;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To:X-Zoho-Virus-Status:X-Zoho-AV-Stamp:X-ZohoMailClient;
	bh=WHhuX4riFv/u0qbcbGbe//OPKzyk6GBnaZUqSAlM4aw=;
	b=k7Qp9bkgbvV9TrWNy/xq61TJ/Mkm5zYbL1AkHL0Oqo/3qF2YMBpJPSUJOvruU75SFkyB
	 zvTgJHb+Nyii2GiD+7UnppkTCvQfbmgrmXf5CrV2oGxgZIfC0PzU5Pmf+XLyBiFgp5Yaf
	 5xB9aawFc4T9iCRSoSbuBNYW/iZvr949iMJLmxCpH0tPVT81XtmjF5eo7t90Nb6WFcPGy
	 fNWRO42wxqkGW1n2Btzj6zsAourccHplLICAbyjXaRBOJQNwfopyaxMV6wW+TtgEWk76g
	 hJmNSakDljWj93yXd5coayp0TFG5HnXtBrf8ZT1aPkmIDYdaucPZ0+UDtuD8QnLg0Iw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bmak.me;
	spf=pass smtp.mailfrom=bmak.me;
	dkim=pass header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PK2zHNX3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.108
Received: from sender6-pp-e108.zoho.com (sender6-pp-e108.zoho.com [165.173.180.108])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01509606A31A;
	Fri, 25 Dec 2026 09:17:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 01509606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bmak.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bmak.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=bmak.me header.i=@bmak.me header.a=rsa-sha256 header.s=zmail header.b=PK2zHNX3
ARC-Seal: i=1; a=rsa-sha256; t=1798190220; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=QpqTMld6bhICj2cQ0J4sHj87XX4EY8PCWhE4KBpJcG5h5oA+3CzrZW7qw9z2/rJ3Jt2vEwBHAva/25vegFoJ7cP5xaIIHiuqGamKFqtbESenU/0995Ks3gcqk5aBzEM5YB3hJM1PJQrTKuk0Z9XX6rvjZhlLmawk00scf/ub1EY=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798190220; h=Content-Type:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=WHhuX4riFv/u0qbcbGbe//OPKzyk6GBnaZUqSAlM4aw=; 
	b=bMC6h/nKfS0IlWYEJonT9WgTfbIbnavv168mbNx8ZgMhPb1KIjRYfEJw/x6T389rcNbPDEBPxbi2tOT1AXD3asbc9b09MaggpX19XFLR9DYnplkoRjikLPHILNn49YW9EBLoSfzH2u/TBNZcQhIBMV1yKu/3la2w3O9l9XDZeyg=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=bmak.me;
	spf=pass  smtp.mailfrom=brian@bmak.me;
	dmarc=pass header.from=<brian@bmak.me>
DKIM-Signature: a=rsa-sha256; b=PK2zHNX3Vif/RBa9C8HXllDW+b7SmxresJ0Nu4GYjnDghL9BqkVEUzV26yVIGLDkrcqhQJ7QBuyspbqV/6hI4Q/tYxzEfa9sTilhaq4R3aRZ83eZSNh4e6ZjKxCfgA2+Xm/LawNay+UsNIvuUxWPUx2ZzKTrISLPjr6qRlDAtvY=; c=relaxed/relaxed; s=zmail; d=bmak.me; v=1; bh=WHhuX4riFv/u0qbcbGbe//OPKzyk6GBnaZUqSAlM4aw=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798190218228146.0550078535274;
	Fri, 25 Dec 2026 01:16:58 -0800 (PST)
Date: Fri, 25 Dec 2026 01:16:55 -0800
From: Brian Mak <brian@bmak.me>
To: Ahmet Eray Karadag <eraykrdg1@gmail.com>
Cc: sofia@schn.dev, jikos@kernel.org, bentiss@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: hp: Report mic mute button on HyperX Cloud III
 Wireless
Message-ID: <04a97486-080a-4ed8-815e-94138fb3a103@bmak.me>
References: <20261225023726.105514-2-eraykrdg1@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261225023726.105514-2-eraykrdg1@gmail.com>
X-Zoho-Virus-Status: 1
X-Zoho-AV-Stamp: zmail-av-0.2.28.1.5.5/298.185.41
X-ZohoMailClient: External

On Fri, Dec 25, 2026 at 05:37:27AM +0300, Ahmet Eray Karadag wrote:
> The mic mute button on the HyperX Cloud III Wireless mutes the microphone
> in hardware. The headset reports the new state in a vendor defined report,
> which the driver ignores, so userspace never learns that the microphone is
> muted.
> 
> Handle this report and emit KEY_MICMUTE. Userspace treats the key as a
> toggle, so only send it when the reported state changes. The headset
> unmutes when it is powered off and the dongle reports that as well, so
> the state stays in sync across power cycles. This follows what hid-hyperx
> does for the QuadCast 2.

NAK. IMO, a HW mic mute button should never cause the OS to mute or
unmute, and should remain separate. On KDE, this will mute and unmute
all mics in SW, which can have unintended consequences. Not to mention,
many users, including myself, prefer separate controls in HW and the OS
for this.

Not only that, but you can end up with unintended state since
KEY_MICMUTE is a toggle. If the OS independently toggles, you will fall
out of sync.

Thanks,
Brian
