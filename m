Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796127248;
	b=xaftdWNlanysT7QMPv74BkgJZueTNaVURcyn6TkgBfHuRMkFTjbc6EGMNb2wOt5OMue3
	 BENsF8HB+wtdHRKgifL9g6X5+//lyIjuaoltcCZs6EtleO7xRTIbCS3IFFAWh9MXtkDUw
	 56N2mQUBwZSvlpsIIcRpIHnZqIzIMJQMc4lT9yWiTMtxVpMgDCP7rvkt/7zIYNao+iuXa
	 8Tur+w9KoEXH7hDsGUvpBeCugDTPu5a3hBrh3pEEnccprW8/qT36aFDUGdHMsoI5L+/ty
	 M+jBlClg9fF6ecpgjbamSl/s+QgwVdMHcT/AkKf8+2OyWYQmfkd9qte5yo9qTkNd6rw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127248;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=Kpm83RNC1JzNZZ047ifD1yshLtm75eRZKpbH4APALK4=;
	b=0r6pIrUKrG9FzTeLzOcrfRxyco4neM4LVLOPSeDA4/yEW1/fsWzUoYskrn6TnBqGy0c2
	 l/+zJTjYci/Fy++Wn82avupOwkLJoEjq54xDlgz9dhw7Tlb22VtIgyNAdbcOKlwG/lGiU
	 /c9F/YEmRpGIMUcDcFJDf0jr/cytvIFjMilMiinh8OAbaWJHxr++a0Y/GKY7jEvJmWYqm
	 Jb0dW9QZcdcXSIHqZxGYcb0z6Af0EDcBykTySjqAZnSyoROKVXMwGPPsZ+ub/kD+dZf0G
	 CYOJkY+vQfAGN49phRdIdj89987M5hmCP2ji+d2I0JzV87bEKwdxeFGuHgIp5sYwvTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mch8yA9i;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24757606A31A;
	Tue,  1 Dec 2026 12:14:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mch8yA9i
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26DA61F0089A;
	Tue,  1 Dec 2026 12:14:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796127247;
	bh=Kpm83RNC1JzNZZ047ifD1yshLtm75eRZKpbH4APALK4=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=Mch8yA9iZC99Y9Y3HXJF+zrf6+Cip4Gerxoc/HU04S4geb5iEgZHOJ4fmKY/vnmcV
	 u9Wzd6ZSQlh6vchQ+sofg++pZ6fgLKONSM+Ke9W5BkbFa97N0ceuFRFT6x0tjnZ9CP
	 sJB3cYuhg7izdmGljn1RPIUaq+BnjoRBZ+PxC1z1q8JD/15ESOFQcJnkZ38SAFoHaY
	 DtFHa0ZEPVEqt5hRuRKfmBd7Dv4ldYDqasiVsRMsS2PnlmDJylQD+nlYkDiOR/Ixf6
	 VF/02PRB6vP12W/jTCMog86QkLoq1jpQcKbzqoOIFCnTZmYeFMnhAaDDbZDO7pPDZr
	 OWQBGQUGYq3NQ==
Date: Tue, 1 Dec 2026 13:14:05 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: "Jesper B. Christensen" <jaytersen@gmail.com>
cc: linux-kernel@vger.kernel.org, linux-input@vger.kernel.org, 
    bentiss@kernel.org
Subject: Re: [PATCH] HID: asus: support the Zenbook A14 (UX3407RA) keyboard
 backlight
In-Reply-To: <20261031215710.11126-1-jaytersen@gmail.com>
Message-ID: <1q9898n3-7r07-1251-q8s6-p5r41ss01444@xreary.bet>
References: <20261031215710.11126-1-jaytersen@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII

On Sat, 31 Oct 2026, Jesper B. Christensen wrote:

> The ASUS Zenbook A14 (UX3407RA), a Qualcomm Snapdragon X2 Elite
> (Hamoa)-based laptop, carries its main keyboard on an I2C-HID device
> with the ID 0B05:0220. Its Fn/media hotkeys are emitted as vendor-page
> (HID_UP_ASUSVENDOR) usages on report 0x5A.
> 
> In addition to the the standard I2C keyboard quirks and the keyboard
> backlight quirk, a few new have been added:
> 
>   QUIRK_KBD_REPORT_SIZE: The UX3407RA seems to only accept 64 byte
>    reports
>   QUIRK_KBD_OOBE: Refactor existing Out-Of-Box mitigation into a
>    quirk.
> 
> The keyboard backlight is software controlled. Since WMI is not
> available on Snapdragon based platforms this change registers a
> separate led device that sends hid reports to the Embedded Controller
> (EC).
> 
> Signed-off-by: Jesper B. Christensen <jaytersen@gmail.com>

Can you please rebase the patch on top of the hardening that was put in 
the meantime into asus_kbd_set_report(), and resend?

Thanks, and sorry for the delay,

-- 
Jiri Kosina
SUSE Labs

