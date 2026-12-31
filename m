Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798718090;
	b=E/P65t/I8eJnfDFxrl4xHQEF3ojwcht5HUKiP0KHpO610CoeoaidCAz5ONSUz1MSu6KW
	 cAzKOMxKrUC7QZPamnChY3kGAB7m7qZ+LWQV5nndPDbXkHkbJ0XUFPhokgiElmqrEdZHD
	 7bT6OR7MIatfliSpa/a5/RyxdBPkydgAG6nPllPqX93w7D1C6BTHZJ0jsbAbvY0lIzn/k
	 z6hKLGzO5ObeUnyA+bf1GJhYNv3L5j6QMMSHFPOdKHgFlGlxquyLEYtwVlwLznRnKPiDy
	 twNSuer/KgTsv9m02t1f9gLo2C7tLe9V0AghcgDDYwHDHzOaVLN2a0MSePB3lAKQjWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798718090;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=MlTD4P1rITnasHvo9Zzv6+6P1MdnDqCgPbMz9l26V6w=;
	b=eMSUwoz6FkUaV9ca06xDkWM0Cj9N8XIgnPuzTiH9EgQCswHbk3g30HhzWeeVKkjD1eMI
	 WDGnhOubRWLsO+w55tHU3zt53JVefNeSBnOrTqYI5RLWRhDHse/GuWb9anC0Lqwcv7vWs
	 JgF9agIsHn87UzyuYKRNlpvNddNhrwG83hD/zVclh5FgrCb2GDDdlyEnNF+OsdBsj5La1
	 FdZGX01+xZOKItr+aC6B0t33vQk1/EQjeD0a+jxgTw7nXV2SisBZ4ca5/sO5Y6ZfVhqhJ
	 P0P/maMDgsfiGb5lpgZwfmcD/29zWsfbuI+O7jaUBGQKGEP6PtxOezrGpKP+b/QUs5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiCl9h2U;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8236606A31F;
	Thu, 31 Dec 2026 11:54:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EiCl9h2U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EE3161F000DC;
	Thu, 31 Dec 2026 11:54:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798718090;
	bh=MlTD4P1rITnasHvo9Zzv6+6P1MdnDqCgPbMz9l26V6w=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=EiCl9h2UXjXFMzdmHvQV8Q0Y8PVyEmPFC5GxxROILPFTB23Ud4i7i17iWe6YxJT3a
	 cSCMIUWckZb4O+DflRtHjvzETmEkvTw4TSKckLYAGfrw58KAdV3g9Yvj9/ASIF+/pW
	 2sNPZ7NPtVybDWhQGtsVAOWU93cpcrZcebquoI83aeelRivt3VE4GUqliiEsaDs/6p
	 wNAIjkCrQkfquszgfStNKC50I3F4Ra48Ngf4lDXGnZZIWaJv5aMB1HeEeW5KP+4wJX
	 M3J4YOTuPl3ppAOwWIHIgZ/P0K1j37fwnOxtUY3xjarDSa2hpP1WD8ZKOOt79evTEM
	 hCt/bD5Juf0ng==
Message-ID: <32955a94-60c4-4aba-b0f4-d79a2c0a01aa@kernel.org>
Date: Thu, 31 Dec 2026 12:54:46 +0100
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
Subject: Re: [PATCH v7 3/3] platform/x86: lenovo: Supply Yoga Book actuator
 properties before probe
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, i@rong.moe,
 linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com,
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org,
 linux-kernel@vger.kernel.org
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-4-mauriziocasciano7@gmail.com>
 <b92b6bf7-a4ad-4c72-82ba-d96a84f2b38a@kernel.org>
 <CAO7O_xhDSv1XOPZpoTbBVaGvrxv6TjAVETjcX_ZtXmB5YjTABQ@mail.gmail.com>
From: Hans de Goede <hansg@kernel.org>
Content-Language: en-US, nl
In-Reply-To: <CAO7O_xhDSv1XOPZpoTbBVaGvrxv6TjAVETjcX_ZtXmB5YjTABQ@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

Hi,

On 29-Dec-26 01:22, Maurizio Casciano wrote:
> Hi Hans,
> 
>> I believe that the solution Dmitry gave to suppress the drv2604
>> ACPI enumeration completely using the drivers/acpi/x86/utils.c
>> mechanism for this and then just fully enumerate them as classic
>> I2C clients is the best.
> 
> I'll drop the notifier and add an X91 quirk to skip ACPI enumeration
> for DRV2604 only. I'll register both clients in x86-android-tablets/lenovo.c.
> 
> Both _PS0 and _PS3 are empty in the published X91L DSDT. I'll double-check
> that on my tablet before testing the change.
> 
>> I actually have both an X91F and a X90F (or maybe one of them
>> is the 'L' model) myself. So if your interested in helping out
>> with supporting the Android model better I can help.
> 
> I'd be happy to work on the X90 too. Could you test both actuators on
> yours once I have a patch ready?

I just checked that my X90 is still alive and I'm happy to report that
yes it is still alive.

So yes I can test on my X90, thank you for looking into this.

Regards,

Hans




