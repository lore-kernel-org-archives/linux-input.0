Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280604;
	b=eCjc6/aDVl16Rku/SDNBnNM/JDYeULwtsTLzLZ1vQ247TPlvZiW71PXgYhjoKBcY5gyZ
	 BSSGX/+9CH/Ks5YUPtncwLkbEcwIKj3FGibSjXENBuJwEfNyfbSUABVdeiTUPUEteElDj
	 LU6xYPFzwODJ6D+amwf540GnGGY7iB0j3If/WTvjYhYcBdMZcFtM6uDKpt8qB0ft4CbJW
	 halPNqxi5lkMtGeUqRd2aVovx41PTxlhvYtOVhT33A9txfAmP/tp6f2xFkyjcF8jXgT3K
	 Pu0d+QOIIxisxrV+99J5JS/KL9mvzxmOILfbqR6cOYbroKWzZhRwvmbTArrLjDwnNUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280604;
	h=Received:DKIM-Signature:Date:From:To:cc:Subject:In-Reply-To:
	 Message-ID:References:MIME-Version:Content-Type;
	bh=v3XGdLr94MTIxriPYBoQShcprdLhnxZnravZwSZt9c8=;
	b=sf3fHN/VX3A7nyr212poM76zm/wpoc5UVicmQNEVd7sMkaYEz7PZPxdGnqy+gEs5zTU9
	 XsQYz7QD6O9af5TgCiphisf3MxGKS2zCXBWUqPeRtMYKClo/ZIYZNqHNqh3b6mFcQo4zo
	 Pmgp9YQUOCNBXfmebzZOj+K9a/5KMwrzn1vsds/tNOnkEhEcFAF0MrOF7kg7bBzPxpfmR
	 JsHfVCNQ/jWLTOFbIogavZa0DpcdVhoiwdbuXsx+xFvx4TqEU1bPK28yFSyhZUAJdlo2f
	 CJMSaPIt9QuB4MkADu8Q6OstKR/HvbGpimR30hUN4u/J0skt3Q/5nqlSlXHXR3MGhlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooYpoUY+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B0D0606A31D;
	Mon, 14 Dec 2026 20:36:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ooYpoUY+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B646B1F01564;
	Mon, 14 Dec 2026 20:36:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797280604;
	bh=v3XGdLr94MTIxriPYBoQShcprdLhnxZnravZwSZt9c8=;
	h=Date:From:To:cc:Subject:In-Reply-To:References;
	b=ooYpoUY+FfZ9NKb6w7JQ6WmwHQR7ErG4VbI/w9qEveyx+1PoPuGBwJDzWOeEf5LsC
	 sC+5OjP+auatKXNf2T0ctFJg0MPabfcEQSpzHHvOvdKNdxT5M4fZyH8dD/mALtm0JJ
	 dw7M1t2dVoCu9eaXx2H5KrrBb3Ez1tvX00dg9UXTqXz65DH31rG0xC36iBtnaJcDoN
	 o6xNR3QZItAmNtX3sOWqPaZoiMkYog1RwekJ9+5v453Tc7RoTmax6pH0CYe2xeQgde
	 owRdeizhbPssx9Y2Ps9mZm/M447meFLf64euqOo/O9aNebVdVq/mSLrOjKf4/cr9Mp
	 lPAh3tT3zBcJw==
Date: Mon, 14 Dec 2026 21:36:41 +0100 (CET)
From: Jiri Kosina <jikos@kernel.org>
To: "Derek J. Clark" <derekjohn.clark@gmail.com>, gregkh@linuxfoundation.org
cc: Benjamin Tissoires <bentiss@kernel.org>, linux-input@vger.kernel.org, 
    kernel@lists.opengamingcollective.org, linux-usb@vger.kernel.org, 
    pgriffais@valvesoftware.com
Subject: Re: [PATCH v3 8/9] USB: core: quirks: Add RESET_RESUME quirk for
 MSI Claw
In-Reply-To: <20261211030844.1379480-9-derekjohn.clark@gmail.com>
Message-ID: <r51s51q6-7691-sr98-4173-84n4p40o14q5@xreary.bet>
References: <20261211030844.1379480-1-derekjohn.clark@gmail.com> <20261211030844.1379480-9-derekjohn.clark@gmail.com>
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

On Thu, 10 Dec 2026, Derek J. Clark wrote:

> The Claw does not come back after a system resume and rebinding the HID
> driver does not recover it. Resetting the usb_device does, so add
> USB_QUIRK_RESET_RESUME for the four product IDs.
> 
> The quirk is device-wide. In xinput mode xpad holds a vendor-specific
> interface with no reset_resume, so the core unbinds and rebinds it on
> each resume and runtime suspend is refused.
> 
> Tested on a Claw A8 with usbcore.quirks=0db0:1902:b before the entry
> went into the table.
> 
> Signed-off-by: Derek J. Clark <derekjohn.clark@gmail.com>

Greg,

can you please Ack this one so that I can take it with the rest of the 
series via HID tree?

Thanks,

-- 
Jiri Kosina
SUSE Labs

