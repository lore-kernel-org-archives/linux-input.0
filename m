Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796070466;
	b=jkeUQ+AgntLt/B9H1uI/p3HbQRHAJM4DagJsHlY09s28PPEJhV6fad7oyhoCcabMnebK
	 8fAtvRUWvhbI4KSiJxKT4ihaacX2cxa7Oc2RI2zaZvmqserE7YfFwi/kFyx497FqbruXr
	 QFujAxjBuOtFxVRIs0a5gLgiqzBiV3DK/isqVeikkQzd8keV+jQnHyi3AaBJeKCHAQGdZ
	 7DMBKgZ1glW3eytH2fDGRlhyfvmu6l5FMRH0LidJS/yzb9Q0VOp281sUADvo5+aD7agYL
	 8R9Y3YZupuB8ROFX/xdSMOcK3pmmbmEcj4X1h0KQ1zWL3TmLXkL0do1ZjroIwj+i79w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796070466;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
	b=XozPCDZuk9Tfnj7hpk28H8bFpiwZlkHBxw/ozKXprPZnrlXU5hvtOI/SNEM69HlK1BUi
	 L8pBOyBPKCLr3f1+IHOzpsaK/qxG1F+3k/E8evV72WmmLTqWjUoFgfxodscwMKK5qlyuP
	 575jfy2v2cbQs8fCWlz/BQTn7V+iXmfWdkQ4Ku3KrrhwWlm62eW99RmmASWBNHnMVSL+c
	 sYw7OinpmA+/pdvV1YH33qGH02aDmJeGkkL1zEPTs1W7ulC1OSWtR23x7XJvyOm3vGzsq
	 tpJ+sPn4VuQv4yS1FaPBR82BHXKf55WXC7xeXTPXiBb5yQqYkdeQ7MzMhmPsFEzbCZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF;
	arc=none smtp.remote-ip=74.125.82.174
Received: from mail-dy1-f174.google.com (mail-dy1-f174.google.com [74.125.82.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C8E606A31A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 20:27:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C8E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=RJcpTOIF
Received: by mail-dy1-f174.google.com with SMTP id 5a478bee46e88-386cf1041cdso10254684eec.0
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 12:27:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796070466; x=1796675266; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=RJcpTOIFaJvwqJFJ36W7umuD6dQIQGZm1bmZyXqxuag3RBBXWeSb0rv2DXtdeAqcKr
         JZhLfRh2jua5i+eLU3XhvraYgJ3UCLeQ4H1eLY1j/QrFbjZhQ2NDBMB2wGegYBUYHmde
         HAI18yICaNzpe7qjDKHy5saxuC79fpGXJgDjlp6o5AI0NdOWthimq7jWuWQGN2TI0HkW
         tebvXFLdOVaDCGVC9EzAxLTUpo7AmDOJ8pzsHb/d8ucpCCKC27UXrQuVQyc8IgVjm1e7
         qiOg6Zcmincn0CuNlt1kf2QuAEzNQB5isBTPKCHgLRKUZxB2UTzSlmwWva8i351ju3cS
         y1Vw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796070466; x=1796675266;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=75wSoUcIYSEmzo/1DBfGomVacxDOxGtYgs0Y8aOMnN4=;
        b=Ram44PWXF6zVTWw60gtUx0HZ4Ijg99uikWJ4py2ZRMSxc4FDRHgzsoX3vC64qKFixU
         b+BHz7yohq+6Q3COts1Sgsp1BxzvsLMZ157jqzzaw+HpwTio0S6BecUxJFluy9+xvjoK
         4BLblCrEA2FFv16qqJvTGGUAmdaVirwEVVyDOLw2RpFfYshlED+vAJUqCB5Z1WLD+hex
         CxOAN3kmHo3dubZP0bVDZPIqIufxaE+3pG8CZjijmFRbCP7EkpKCjJiA0T+UPuijVNaz
         t4hZQXHTDucVLjXaS1ACyQ2voXVI0osKEzehdCwRkg6/ibyCBSjRP+0Y/GIghV/na8XF
         Kr/A==
X-Forwarded-Encrypted: i=1; AL+hErGP4oBlJmjkjsPdpyhicckIhuuDXNTUPpDzXqLfKN//gTqnhXKejyezXvPUAb7tmlWLQUTZV1Q698O5Kg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+ufKRfr2NI5wZol+nlrWBxSs6CASmEjz/33Rq0X7ML8ZBZ0hHM
	LFbk5fel/VkjYG2iJHjMbvouJQFq1Jbrvgmj4ndn7epF72Vhh/Nm+ePA
X-Gm-Gg: AZFdTZdieckRQsU/5xJWGD/jvS3oz/HXsfOoip4SsEL5iKwp+zXIXQqx1Kx3Ks3fx9f
	dwkRTnXBdmcFI3TJKPMdNQ62BGTnZbDCyecIUj6Q0dzLItGT/l5hxAShNGvj2FCqLfXBBvH0bu3
	/KhjeAanov2YvHMlXc0GSkqsyR83VoeehuW4tPS9+AX15b4sdjBEYB+7IcJEgA9Fx2LtFbASq8q
	+tUA8Ey1/7qW61szagcTiYCvPRjzSqbgxTkM4Kv2wfyRwpZHrpy3/AZZWzV9Q96U3xoIbRhy3bO
	WelzUS+D7+3w7+/BNUm+AUPP93/1hfqad85FLZ2MLKF/JIONSkufa0nrwWZIwFgGeEGyxgSllwc
	vYE10LKeChe8O5D7cwPwvyDc5+stYiU74FXPrt3aBZxdyZp/HquzwTt+ZlwAlKToir/cvcXtqC6
	xLIXG0WBt6MHJ+kvufsz5SsxgIAwhiHk2ULVA2y6V5tsF+xqZDgIrp2cTD5o11QOqNqFKuM1XCP
	6NwPk9ujxUxFIu9zrqgCOxpKkBFaENjt9snDbBGrjGg9I2D8kBPSeLFo5rJ65t7fAYdguGjbgxL
	GdMOhiMiiFPOq/2HORCuBzTNosuO2ekhCJzCcrTQEXGq8yj1zKJcDOycpqIfoMtsaFGxqg==
X-Received: by 2002:a05:7300:c001:20b0:386:d2a2:135b with SMTP id 5a478bee46e88-386d2a213e1mr16411114eec.39.1796070465577;
        Mon, 30 Nov 2026 12:27:45 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:9f42:1ffe:38c8:d6a])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385666e7f59sm107611648eec.6.2026.11.30.12.27.44
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 12:27:44 -0800 (PST)
Date: Mon, 30 Nov 2026 12:27:41 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: Jiri Kosina <jikos@kernel.org>
Cc: Benjamin Tissoires <bentiss@kernel.org>, 
	Gideon Heinz <gideonheinz02@gmail.com>, Filipe =?utf-8?B?TGHDrW5z?= <lains@riseup.net>, 
	Bastien Nocera <hadess@hadess.net>, Hans de Goede <hansg@kernel.org>, 
	Edwin Velds <e.velds@gmail.com>, Stuart Hayhurst <stuart.a.hayhurst@gmail.com>, 
	Andrey Smirnov <andrew.smirnov@gmail.com>, linux-input@vger.kernel.org, linux-kernel@vger.kernel.org, 
	stable@vger.kernel.org
Subject: Re: [PATCH v3 04/14] HID: logitech-hidpp: disable works before
 stopping transport
Message-ID: <aw3cIKbh1kWJeXAp@google.com>
References: <20261120-hid-logitech-hidpp-v3-0-cfe2caa1d0eb@gmail.com>
 <20261120-hid-logitech-hidpp-v3-4-cfe2caa1d0eb@gmail.com>
 <r078ror3-9q6q-s581-35r4-63pnp1p93s85@xreary.bet>
 <awCMOvYf64DZfuWF@google.com>
 <73r1s387-pn80-s74n-o50s-056r1pn8512n@xreary.bet>
 <2F4EEC0F-5662-4FE4-B9A3-9FCB83B587B1@gmail.com>
 <op182q3s-q21q-2r18-9p5n-60p7003o64o1@xreary.bet>
 <awDGXhaRpNcNirgq@google.com>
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
In-Reply-To: <awDGXhaRpNcNirgq@google.com>

On Fri, Nov 20, 2026 at 02:16:21PM -0800, Dmitry Torokhov wrote:
> On Fri, Nov 20, 2026 at 10:45:21PM +0100, Jiri Kosina wrote:
> > On Fri, 20 Nov 2026, Dmitry Torokhov wrote:
> > 
> > > >> Ah, yes, I un-exported it in my hidraw cleanup patch series that you
> > > >> just applied.
> > > >
> > > >Hmm, but that cleanup is sitting in hid.git#for-7.5/hidraw, while this 
> > > >build breakage occured in for-7.4/upstream-fixes, which is based on Linus' 
> > > >tree and doesn't include that hidraw cleanup ...
> > > 
> > > Doesn't next mix it all together? 
> > 
> > Right, the build fails on for-next, which is a super-merge of all the 
> > topic branches. Sorry for the noise,
> 
> So how do you want to handle this? Keep this series as is, and apply,
> and drop either entire hidraw rework or just the offending patch and I
> will resubmit it once Logitech rework settles in?

Jiri, please let me know your preference.

Thanks.

-- 
Dmitry
