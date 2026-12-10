Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796892919;
	b=dillDIWoHNSCY7BEFnNcpwxXguP3gInq2VJMq/gMU9pDt10w/sNTWZM8tOGrijgFvskE
	 HzOLuG4FEHQc+rYzBlOJShqoIvEkB2VWxEsfq4hZ3kmirnm4yfTzLMitUBTEZXACoK58B
	 O9vHvOc1U+1IEQmIfuSjH3j/aTgZKFNkzmjLRxmrdf1A4vJDmGmURc+2GUYTK/i+DOiR+
	 iYqFUnYyPREMH/iMMBj5tD0QlXDOpnqupB4d32y3gEKVQ/PU3Y2BgpLl5dmo5EDdxBh3i
	 vjSL7pErlfrRO/vOozuoepZsCLNSsooANl5ueVFmbDEfqTINvC+OBLAea01orh/QjNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796892919;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=VOQcR2QTmvKkCOmQip9VGDZFLUzZU6SCq9ofBbbj120=;
	b=YL7L2rQBj4mINlsD4bsALjILXvUE6K+qqPSEw6m8UhSwRqxamvYW7GgFsq4gE5CRiZ83
	 VhdpyhvSP9HWPTz/lFJQrU2FZ6+ccf5osJ3ZwSdk9Ho/6TsXRwb57fxmNv6MWXTt3hzet
	 yfod0cAhnQ6GZwmOPda60W5NolFviJljaZ6+SUUTzAVed70Kriy2Dn3FGmZ/jbqLdYOkd
	 9okv/K3KWvvDJY7FwDlMfl3MUEK/MI4aSoRhGE2NZQd4CvKtS9WuB488jv8FzGniilDkd
	 1B9ujiMQ9JQ3mix71AxcQRj1OHzOxtKqIe574YfSM2w1h+IHDbuog1Jk4FkZA06Dmeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6T+7RGZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C36E606A334;
	Thu, 10 Dec 2026 08:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=linuxfoundation.org header.i=@linuxfoundation.org header.a=rsa-sha256 header.s=korg header.b=X6T+7RGZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 623D41F0092B;
	Thu, 10 Dec 2026 08:55:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linuxfoundation.org;
	s=korg; t=1796892919;
	bh=VOQcR2QTmvKkCOmQip9VGDZFLUzZU6SCq9ofBbbj120=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=X6T+7RGZR4gyW8HfIOuzA8n5tlEF1pAYXUPOtDLLnvvaGrwrbMgiCeaCo/Dck7bhl
	 IkcxsOHOK45X8DiCL/HCyJIsGdo1g6rpQ+Vhezabee8ebzLh+2xoBl5SAfBdWWY5Pc
	 PFReQzY7lmIMXuIYW+BpX2f1FS1Tnw88KZcif31E=
Date: Thu, 10 Dec 2026 09:54:20 +0100
From: Greg Kroah-Hartman <gregkh@linuxfoundation.org>
To: Peter Korsgaard <peter@korsgaard.com>
Cc: Lee Jones <lee@kernel.org>, Jiri Kosina <jikos@kernel.org>,
	Benjamin Tissoires <bentiss@kernel.org>,
	Filipe =?iso-8859-1?Q?La=EDns?= <lains@riseup.net>,
	Bastien Nocera <hadess@hadess.net>,
	Ping Cheng <ping.cheng@wacom.com>,
	Jason Gerecke <jason.gerecke@wacom.com>,
	Viresh Kumar <vireshk@kernel.org>, Johan Hovold <johan@kernel.org>,
	Alex Elder <elder@kernel.org>, Sasha Levin <sashal@kernel.org>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Kwok Kin Ming <kenkinming2002@gmail.com>,
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-usb@vger.kernel.org, greybus-dev@lists.linaro.org,
	linux-staging@lists.linux.dev, bpf@vger.kernel.org,
	stable@vger.kernel.org, Jiri Kosina <jkosina@suse.com>
Subject: Re: [linux-6.12.y 3/4] HID: core: introduce hid_safe_input_report()
Message-ID: <2026121009-landfall-pronounce-be9d@gregkh>
References: <20260601083642.908433-1-lee@kernel.org>
 <20260601083642.908433-3-lee@kernel.org>
 <877bhhy1tg.fsf@dell.be.48ers.dk>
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
In-Reply-To: <877bhhy1tg.fsf@dell.be.48ers.dk>

On Thu, Dec 10, 2026 at 09:31:07AM +0100, Peter Korsgaard wrote:
> >>>>> "Lee" == Lee Jones <lee@kernel.org> writes:
> 
>  > From: Benjamin Tissoires <bentiss@kernel.org>
>  > [ Upstream commit 206342541fc887ae919774a43942dc883161fece ]
> 
>  > hid_input_report() is used in too many places to have a commit that
>  > doesn't cross subsystem borders. Instead of changing the API, introduce
>  > a new one when things matters in the transport layers:
>  > - usbhid
>  > - i2chid
> 
>  > This effectively revert to the old behavior for those two transport
>  > layers.
> 
>  > Fixes: 0a3fe972a7cb ("HID: core: Mitigate potential OOB by removing
>  > bogus memset()")
>  > Cc: stable@vger.kernel.org
>  > Signed-off-by: Benjamin Tissoires <bentiss@kernel.org>
>  > Signed-off-by: Jiri Kosina <jkosina@suse.com>
>  > Signed-off-by: Sasha Levin <sashal@kernel.org>
>  > (cherry picked from commit 301338b8edadc67a42b1c86add975091e66768d9)
>  > Signed-off-by: Lee Jones <lee@kernel.org>
> 
> What happened to this? I do not see it in linux-6.12.y yet, and without
> this USB HID devices sending reports shorter than their report
> descriptors are broken since commit 0a3fe972a7 ("HID: core: Mitigate
> potential OOB by removing bogus memset()") was backported (in v6.12.114).
> 
> Same for linux-6.6.y since v6.6.160.

This commit is in the 5.10.273 5.15.224 6.1.191 6.6.160 6.12.93 6.18.33
7.0.10 7.1 releases.  Odd that there are two git ids in it so did our
scripts get confused somehow?

thanks,

greg k-h
