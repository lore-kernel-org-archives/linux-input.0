Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639880;
	b=hUbiFT7x98F/pIdcUxvjiH0dMg5ONVXurUfcVxI6BC7QcjsCObRb6b33V99zY7Tkq7jI
	 gbR75yyTvTuNStszdJkSJg+6N6WhQRhYgbq3xrQds16M5Jkwl1ibCGJVn6vbqE21JWs50
	 5sMP8/GSEqGp5rOdMa3OVISLSPx2+wgV9lztkdtjT4XYY+rT6scebQEn45/g+Nz2jAQnj
	 GnvG3pSCmnfueiALHsmfjPHJE3iTomiZX9nxwl9KwDtaeEQYNL4slcR8XAayOomtGx8N0
	 vmd/e25GtH706UMNbu5u8pjkUGE9A82r8Dz7aJNQ19qt8xuEBJzt56nXHyKeQ5LY76g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639880;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=S6LSixm7hvxLgz5kvVs3RngG6W/grF+2muTJwzxdYqE=;
	b=ZpA9G5a64LdDgpdzix92yerV19aXQkjYczvitTkuXLvDLgaqeqwu7q09Vo1FrDLrOMP4
	 zASGi60zyXg/wUUkFS8do3po8Ij148JeNUphjRbCDdqBCPq3X7Pz85TYiDhUqoqwujdnD
	 zV9oT20/qPWWjV3EHnf5I/EivrteQmknrkTtH+Ol/ZqonsxUl98Kl/p8ZWN6pQpvwg6zX
	 E8r5L7Q8sCQwDWbyhbTKFZoma9/DLsfBxest6LKl3e+hdzK2MwlYXx2CrR/d+sSPJfqyZ
	 kW5lqFuVEivYQtR5EX+ob03buXrns/oKN4RQ/fahZxgD6txmQkiwhwidcH3x5WtY3jQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdpwyFN9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EE4C606A31D
	for <linux-input@vger.kernel.org>; Mon,  7 Dec 2026 10:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KdpwyFN9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13F391F00936;
	Mon,  7 Dec 2026 10:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796639880;
	bh=S6LSixm7hvxLgz5kvVs3RngG6W/grF+2muTJwzxdYqE=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=KdpwyFN9RQc6E1578vWoF0XOCgwAqR80nx8coJXK9pDC/iT7GpGw1TjGE0DgJFp6j
	 z9/VxH/vKSuum2v9lkdfnW/vPuJ0NCEQuSuZFgpz0dGzYeh2yXoiY0P9k2q6/rFqAy
	 3jANt9tx6OD7Sv0mHbW6gGpiq9Yqhjempk9rG8X/qSjFJk56GN+CVJEfi0+X7WZXQ8
	 aShlU71qnsmX1rJKqaiimi9OWmSJJeCtldpoh5xwPwWkgX5EDCLvthcDyvvBk4mhNk
	 KDL6WBxsDYt/EiiqAOcPlkVN/+xpobm9yQN43okStMQ0oZgZDSoW2DdWNr8HPbbTSE
	 tUJnbilc4LX9Q==
Message-ID: <2fe9080d-0bb2-4918-b858-1733b51a449f@kernel.org>
Date: Mon, 7 Dec 2026 11:37:55 +0100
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
Subject: Re: [PATCH v2] Input: atkbd - skip deactivate for HONOR XWC-P's
 internal keyboard
To: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>,
 Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: linux-input@vger.kernel.org, Rey Sky <2649730335git@gmail.com>,
 stable@kernel.org, zhanjun@uniontech.com, Mingcong Bai <jeffbai@aosc.io>,
 Kexy Biscuit <kexybiscuit@aosc.io>, kernel@uniontech.com,
 Donglin Lyu <donglin_lyu@outlook.com>
References: <20261207-honor-v2-1-cfb8cc88b8ea@linux.dev>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <20261207-honor-v2-1-cfb8cc88b8ea@linux.dev>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

On 7-Dec-26 08:50, Cryolitia PukNgae wrote:
> After commit 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd -
> do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID"), HONOR
> XWC-P, aka HONOR MagicBook Pro 16 2026's internal keyboard stops
> working. Adding the atkbd_deactivate_fixup quirk fixes it.
> 
> DMI: HONOR XWC-P/XWC-P-PCB, BIOS 1.09 03/19/2026
> 
> Fixes: 9cf6e24c9fbf17e52de9fff07f12be7565ea6d61 ("Input: atkbd - do not skip atkbd_deactivate() when skipping ATKBD_CMD_GETID")
> Tested-by: Rey Sky <2649730335git@gmail.com>
> Cc: stable@kernel.org
> Signed-off-by: Cryolitia PukNgae <cryolitia.pukngae@linux.dev>
> ---
> We have encountered the same issue across a vast number of HONOR-manufactured laptops—in fact, it appears to affect their entire product lineup (we have yet to find a single model that does not require this quirk). As it stands, the keyboards on these devices do not work out-of-the-box with the kernel. Should we consider applying this quirk to the entire HONOR brand, rather than waiting for individual user reports and adding them one by one?

Yes, please send a new version squashing all the existing atkbd_deactivate_fixup
quirk entries for HONOR laptops into a single quirk matching on just:

			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),

This has already been done for "LG Electronics" and it seems like
a good idea for HONOR laptops too.

Regards,

Hans



> 
> Cc: zhanjun@uniontech.com
> Cc: Mingcong Bai <jeffbai@aosc.io>
> Cc: Kexy Biscuit <kexybiscuit@aosc.io>
> Cc: kernel@uniontech.com
> Cc: Donglin Lyu <donglin_lyu@outlook.com>
> ---
> Changes in v2:
> - oversight
> - Link to v1: https://patch.msgid.link/20261207-honor-v1-1-bec5533ede5d@linux.dev
> ---
>  drivers/input/keyboard/atkbd.c | 8 ++++++++
>  1 file changed, 8 insertions(+)
> 
> diff --git a/drivers/input/keyboard/atkbd.c b/drivers/input/keyboard/atkbd.c
> index 019cfa8553f9..9e77abcf6031 100644
> --- a/drivers/input/keyboard/atkbd.c
> +++ b/drivers/input/keyboard/atkbd.c
> @@ -1919,6 +1919,14 @@ static const struct dmi_system_id atkbd_dmi_quirk_table[] __initconst = {
>  		},
>  		.callback = atkbd_deactivate_fixup,
>  	},
> +	{
> +		/* HONOR MagicBook Pro 16 2026 */
> +		.matches = {
> +			DMI_MATCH(DMI_SYS_VENDOR, "HONOR"),
> +			DMI_MATCH(DMI_PRODUCT_NAME, "XWC-P"),
> +		},
> +		.callback = atkbd_deactivate_fixup,
> +	},
>  	{
>  		/* HONOR MagicBook Pro 14 2026 */
>  		.matches = {
> 
> ---
> base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
> change-id: 20261207-honor-e8d133610653
> 
> Best regards,
> --  
> Cryolitia PukNgae <cryolitia.pukngae@linux.dev>

