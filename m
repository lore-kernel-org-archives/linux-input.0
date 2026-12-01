Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796126876;
	b=L2LiBQD10riaT2xFhid3MsUYcIRiLMk2mJWOEfOFEwyx6E6DkDQVCyr1yDgzKHgm6pmY
	 cW8qmj6gpP7VJDq44G13JM5q4eej0CMhkq8XXwqMNiT9QRI4jXsl1Fjg9lgnK0kSfvM12
	 Y5pajr+iCxNtXsVXdsw+MBFV3tUWRFq8HyBdXm3p9riZlWHlw7YC0TwioHq46mWSf0nty
	 rwYI6+40BfezUETsTwsscHAON8WhdU2fLN5TVZcEny8iKycWKPPHv02RVs6rLO3KOC9+U
	 ZYve6pSpJd781UkGlhG55ox9blPfgXtbp8IsW3Y5fOjNE1tTIxEF3lc2ghcvcCfU+4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796126876;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=3N5eQ2t0h5JYVDqv6ZtuFiIjTxsSX2bFFhPyV2aNxyM=;
	b=mzMn17wR5UvytXriDNTX1DfGIzVWSvrDOv19nExoOnOzDZBNUOGfpwdBp6IXJAgrCITQ
	 uvvMA65LQOhixtRs4qrCrviN+l2aFtfA63g6UxxrrKtPNymDuyq5PaoCen2pjc4e09E5i
	 K87MGVKjCteHIViheqPv5LYY5k3MKCcuQgg5G/0B0TD/DhgY19EH6WImyi2JXlX728oIs
	 jSBJAYPZilrRE4WsjEqjzBbiAhE97qUOR7cSp3cPN/BdCaTB02GC7rn3lFcDz6mC3ub6e
	 e7Vzs4JPVTt345avBSGnBW2Z43QsKNMLYZ+2qkVqwh3Ttf+FKMYy6AywPlnvaNq3LNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLC1KodK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B27E606A31A;
	Tue,  1 Dec 2026 12:07:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lLC1KodK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F7451F00898;
	Tue,  1 Dec 2026 12:07:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796126876;
	bh=3N5eQ2t0h5JYVDqv6ZtuFiIjTxsSX2bFFhPyV2aNxyM=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=lLC1KodKwFSh8s4iBFlTpCx58P735U3ZkPv8HnsHZk3coS/eawatM29KOIik2Gee/
	 opZQUmHU6tbvjzddtIROJ6Z7bUhGcyhvKTSnTLTkib3Zwyw6CdoO97H6S0k8PBfid7
	 i6dvdFriL9yPsToZ6c8GxNaQInzxyziGWk7BTXbd8KBkNwNtUcbQnhq428FntU0+k2
	 7R7NsWbOD8KyqdbZR92CtsgYXTJfzd93exVvw5G9ii5fJLNH1okJW5GpP/jwvdCf0z
	 I+7hvnpgeJsQFm/ssdXYfMTJKB5bBrOWteIzdz5S3/AIByrtko6MZmRcwJzI6S/v/A
	 +SUhY8MW6o6XQ==
Date: Tue, 1 Dec 2026 13:07:53 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: Jonah Dybas <jonah.w.dybas@protonmail.com>
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    linux-kernel@vger.kernel.org
Subject: Re: [PATCH] HID: asus: add support for the GL553VW keyboard
In-Reply-To: <20261030-gl553vw-kbd-v1-1-cbbd88493511@protonmail.com>
Message-ID: <5or29442-q942-s4q7-r8rp-6276n13n44o6@xreary.bet>
References: <20261030-gl553vw-kbd-v1-1-cbbd88493511@protonmail.com>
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

On Fri, 30 Oct 2026, Jonah Dybas via B4 Relay wrote:

> From: Jonah Dybas <jonah.w.dybas@protonmail.com>
> 
> The built-in keyboard of the ASUS GL553VW (ITE Device(8910),
> USB 0b05:8176) is handled by hid-generic, so its backlight cannot be
> controlled and the Fn+F3 and Fn+F4 backlight keys arrive as plain F3
> and F4.
> 
> The laptop's BIOS (306) offers no working WMI path either. DSTS for
> ASUS_WMI_DEVID_KBD_BACKLIGHT always returns 0x8000 and the related
> DEVS handler is an empty stub, so asus-wmi never registers
> asus::kbd_backlight on its own.
> 
> The keyboard does implement the vendor interface used by other ROG
> keyboards (usage page 0xff31, report 0x5a). After the "ASUS Tech.Inc."
> handshake it reports backlight support in the functions query and
> accepts "5a ba c5 c4 <level>" to set the brightness (0-3). The
> backlight keys are reported on the same report:
> 
>   5a c5 -> Fn+F3 (backlight down)
>   5a c4 -> Fn+F4 (backlight up)
> 
> Add the device ID with QUIRK_USE_KBD_BACKLIGHT |
> QUIRK_ROG_NKEY_KEYBOARD.
> 
> Tested on a GL553VW (BIOS 306) by binding the keyboard to hid-asus
> with these quirks through new_id on a 7.0-based kernel. The keyboard
> backlight (asus::kbd_backlight) is registered through the asus-wmi
> listener and can be changed from sysfs and the desktop. Fn+F3/Fn+F4
> adjust it, and the level is restored after suspend/resume.
> 
> The investigation, this change and a first draft of this changelog
> were produced with the help of Claude Code (Claude Opus 5.5), then
> reviewed and tested on the hardware above.
> 
> Signed-off-by: Jonah Dybas <jonah.w.dybas@protonmail.com>

Applied, thanks.

-- 
Jiri Kosina
SUSE Labs

