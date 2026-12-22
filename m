Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797942208;
	b=v3Khx8LazC05xNOb9QBKzRTatJIZcpIY+HgK8VLUtxJ8ZrOo510kcj1KC1uSgs1ohUf9
	 rJF0N5ExiMkm4z6zHJ6zaHvuE9VnfP0AqpcdjTP3adJxYDc+i9iC9fDVLcW7pXSBVJnIs
	 l6RdKt1pV6CyK2oVhR+he8TvfNuER2CXVSO2I+V3k1DbEue89rVotE8ZUQl6SAuOhFr9n
	 taFZabis4LM338uZv0+Z4Ta2mG8lGTjacEFYmZ0TBq4P1riLdBhf16bs1ejbPVmBdf9C1
	 usERsGb1mwchublFbFwZDbZqsd8DLhjyl4DOpUL39JKiXmpCGSkXPzdyMZv4O35Fs+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797942208;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=EK+oUF4g4KriDu3ede5mbbX7XoKG9g3gC3aHI8gEZXc=;
	b=W9t38E5kCe/XEXa6fRmi2+SILpxqLlIonCiKeeVNZoKzkYnCNm2JmyVeFDEVUZNPtbRD
	 P+pO6/Qlamp+5LXmcqh0VO9MLsfi2KSXsmcXii+SSxZU39eSHfJjDLrrrloK1cTF14Yzs
	 zToxLE+3IMErjXLVkGi3VqjydyZgngHQzDDk6oyd8gaMl513qwVwfBuC4pqbGXhoTM6/0
	 iMvLM/LlUFgOA/5y1KDys+vgZimgLLCn7QxSN8fNrdYXREkM0tzoeNBc5VIfq+liK/GSP
	 ZeBAeSGK5ZZyIdis05QtwhmvxXzeA1fgxOT8BlT6OYjI7eKmqQQwcIpmPvcLxOpkobA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6ZUQxHU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C060606A334
	for <linux-input@vger.kernel.org>; Tue, 22 Dec 2026 12:23:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=M6ZUQxHU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 70E021F000DA;
	Tue, 22 Dec 2026 12:23:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797942208;
	bh=EK+oUF4g4KriDu3ede5mbbX7XoKG9g3gC3aHI8gEZXc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=M6ZUQxHUURgdZaOQMkD2meQIqtqswSHRCk165KRoNK9daMMBa0e/Cxwez+iyxov1U
	 MNI+WPRLXf7+UOx2ryvhkZptP6k1c4ZKoLNzfbEJ06FwSligc1a0n6XazMM2vhI2db
	 pU+M8D6yi3Va+vo63ILh8yOcENxDmEFyCRCF0HWHrO542+6dvQ6riiX4XnkK0nPYQ1
	 LKrZGu9ywajk7SGk6P+NEWKTYh6O9gQjSC+MdR1mik5ANRJuLyZ4D8/XgmHy8/JeVH
	 lW0s2i8YaiNmtAdZGoLW4GJL+tfScLDJpdjyqO0idiSMJYQOJILvZsVevc1nKOrElg
	 qOL1aQDD3saVQ==
Message-ID: <c57f08c0-5560-4437-a9e6-967acd7aff25@kernel.org>
Date: Tue, 22 Dec 2026 13:23:25 +0100
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] HID: input: Update stale Elan battery quirk comment
To: as211303@gmail.com, Jiri Kosina <jikos@kernel.org>,
 Benjamin Tissoires <bentiss@kernel.org>
Cc: linux-input@vger.kernel.org
References: <20261221-fix-elan-battery-comment-v1-1-5e73e227cc53@gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261221-fix-elan-battery-comment-v1-1-5e73e227cc53@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 22-Dec-26 00:19, Artur Serhieiev via B4 Relay wrote:
> From: Artur Serhieiev <as211303@gmail.com>
> 
> Commit 227312b4a65c ("HID: input: Add HID_BATTERY_QUIRK_DYNAMIC for
> Elan touchscreens") switched the generic Elan I2C and USB entries in
> hid_battery_quirks[] from HID_BATTERY_QUIRK_IGNORE to
> HID_BATTERY_QUIRK_DYNAMIC, but left the comment directly above them
> saying they set HID_BATTERY_QUIRK_IGNORE.
> 
> Update the comment to state that Elan touchscreens use
> HID_BATTERY_QUIRK_DYNAMIC and only mark the stylus battery present
> once a valid battery report or charge status is received.
> 
> Signed-off-by: Artur Serhieiev <as211303@gmail.com>

Thanks, patch looks good to me:

Reviewed-by: Hans de Goede <johannes.goede@oss.qualcomm.com>

Regards,

Hans


> ---
>  drivers/hid/hid-input.c | 5 +++--
>  1 file changed, 3 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/hid/hid-input.c b/drivers/hid/hid-input.c
> index 20d4cd8a6..9e34760e2 100644
> --- a/drivers/hid/hid-input.c
> +++ b/drivers/hid/hid-input.c
> @@ -403,8 +403,9 @@ static const struct hid_device_id hid_battery_quirks[] = {
>  	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, I2C_DEVICE_ID_SURFACE_PRO_12IN),
>  	  HID_BATTERY_QUIRK_IGNORE },
>  	/*
> -	 * Elan HID touchscreens seem to all report a non present battery,
> -	 * set HID_BATTERY_QUIRK_IGNORE for all Elan I2C and USB HID devices.
> +	 * Elan HID touchscreens expose a stylus battery even when no stylus
> +	 * is in range; use HID_BATTERY_QUIRK_DYNAMIC so it is only reported
> +	 * as present once a valid battery report or charge status is received.
>  	 */
>  	{ HID_I2C_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },
>  	{ HID_USB_DEVICE(USB_VENDOR_ID_ELAN, HID_ANY_ID), HID_BATTERY_QUIRK_DYNAMIC },
> 
> ---
> base-commit: 05d8c8475bbbe25471dce23ae7198321c11dc6fc
> change-id: 20261221-fix-elan-battery-comment-c4dc8fa0deed
> 
> Best regards,
> --  
> Artur Serhieiev <as211303@gmail.com>

