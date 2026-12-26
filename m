Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798322113;
	b=Kk5Udm/SorvckWr8WrfikE3o6ttBDdyjjxdn+7FnQRhr+XF5KLVgamZMtDrE8F2jMkTt
	 xeSs2AAPL9f+gk5L6U0lvtjxEQVevvH3k+sRDblyf/nIDloAKu3PPwDsjiCytIOuwWnCz
	 gZwAeRxk0XBi+y+I4toHDIGjO1gQ5BBuFegbZ2aSP7XWParTaczh4WOQSS8OCkvVVDvoZ
	 OWs3+5lmsVg75mBN5cGo21Z/LSwR7uZq6YppEDeky3Iy5Rt+iGiGCgDEhiDD3mcKf4/GZ
	 1D4Pln90S9vFTu7NyLIwgHkby9+6rbT42lp7MVd+wgot/aFIT379BO6sTMK3xWKiR2w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798322113;
	h=DMARC-Filter:DKIM-Signature:Received:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-ZohoMailClient;
	bh=dA37B2cZImBpSVJfayPdPrnEVtMykuJM7DH5dvotn/I=;
	b=JdbXBGiPyOGvUkYr6lbaSAI/zEIMryCeOC+8vcm1bBZLvurONrxhUBsLuTbtoJ39r0/N
	 9EI4Uz7D8XseJCaiU/6RT3IIcGc13xDnpXrBZC3li1dQvAfdkRSTtAnS/KSXOm8PPEZ2P
	 sT1yj02VVX/EmITFGn9COzg2STc1PZQkeBbDA0oUXw2ViogXe743xlPjBC0QrgrM46G79
	 v+KlhaJrWht2j5+G90AP/UoTInRdZ8DkZD84orcn3BvhZpBMQ6+2PJXRKY2y8iBZqIbrW
	 ZUXm5ikKdZXi7DycC/1JB9WzlboeNBqM3p7BOv1i4Fhs/ibwUT/1hS1WJ6KImFHobPQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kNnZwLTg;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.14
Received: from sender5-op-o14.zoho.com (sender5-op-o14.zoho.com [165.173.182.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4FD8606A32C;
	Sat, 26 Dec 2026 21:55:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B4FD8606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=kNnZwLTg
ARC-Seal: i=1; a=rsa-sha256; t=1798322093; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=SAYwx3JWl3PJZ++I+yCe4ehN0gJfQpefyjo37XHB1hlPNpC3QGSXhvnNHmUILbR99Ih0FTiaTZ0cy1TcDeDtc5htKis/d0TdLEKadKtIYv8UefCwf7vDwAR8Ep4HrMSbn58ToCYI4q1JbCYOA8nzizzekFxD3BAuhheesj2gBNA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1798322093; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=dA37B2cZImBpSVJfayPdPrnEVtMykuJM7DH5dvotn/I=; 
	b=RL8jWcp4Szwo1eMVU4165t8pMbrwJmBx4RJhkvPVLIf9XTDxTp0K/NcaxLbXbPEkcctFaXt2RPNs578y0RWwX5daG8eD78xCtse1IhQyO3o5qeO4OgxI/2Yqy0zo0YG1zhDF5CNbNFiuju2EeyGiRbpEtIsRZcWSYZxw72S9GCU=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=kNnZwLTgUleYPfk89dRxb5bxGBQ4ANYjq7eTzs70lpcR3pYuAMDTgNEWwSI8TOzzSPiOIw3Kh6SAhylfsgjJXimlPyFC/a7ooIFQ5SEHmmLddkch3ez4jZV+/yCGxgd+6oFSkH6nzfp5qPIcWW877u0HjlvkVLLwag5oXPe4FClItJgAjgwKY9+jRhnhik3RQmEYgIlyRmLZPZ7oErbYQD/D0WvRKU+LJJy5KVbOd/GEEGCR85KqJ5Inv0y2XPljEZXp7e4RQ/jGhEKKh3/BO9YbdDKCyZ1aTlHxkz+gD1FXq8kgPtiho6le3DGwePghH1haSWB960ybT+37T1mv0A==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=dA37B2cZImBpSVJfayPdPrnEVtMykuJM7DH5dvotn/I=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:MIME-Version:Message-ID:Reply-To:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1798322088581968.6930386830918;
	Sat, 26 Dec 2026 13:54:48 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v7 2/3] platform/x86: x86-android-tablets: Add Yoga
 Book TS3A227E
From: Rong Zhang <i@rong.moe>
To: Maurizio Casciano <mauriziocasciano7@gmail.com>
Cc: hansg@kernel.org, mpearson-lenovo@squebb.ca, derekjohn.clark@gmail.com, 
 i@rong.moe, linux-input@vger.kernel.org, ilpo.jarvinen@linux.intel.com, 
 dmitry.torokhov@gmail.com, platform-driver-x86@vger.kernel.org, 
 linux-kernel@vger.kernel.org
In-Reply-To: <20261224232935.572695-3-mauriziocasciano7@gmail.com>
References: <20261224232935.572695-1-mauriziocasciano7@gmail.com>
 <20261224232935.572695-3-mauriziocasciano7@gmail.com>
Date: Sun, 27 Dec 2026 05:54:38 +0800
Message-Id: <179832207881.25444.13933480231330014432.b4-review@b4>
X-Mailer: b4 0.17-dev-106ec
X-ZohoMailClient: External

Hi Maurizio,

Thanks for working on this.

On Fri, 25 Dec 2026 00:29:34 +0100, Maurizio Casciano wrote:
> The Yoga Book YB1-X91F/L firmware describes the TS3A227E headset
> detector as a secondary resource of the RT5677 codec rather than as an
> independent I2C device. No client is therefore created for it.
> 
> Instantiate the device on I2C1 at address 0x3b. Let its driver
> request the active-low level interrupt. Match the button reference
> to the nominal 2.7 V output of RT5677 MICBIAS1. With the Android
> kernel's 2.8 V reference, a Blukar headset produced spurious
> volume-down events on resume. This setting changes only the
> detector reference.
> 
> Allow one second for the plug to seat before impedance detection.
> At the default 90 ms the switch sometimes classified a JBL headset
> as headphones. Repeating detection without touching the plug then
> found the microphone. At 150 ms we also observed an incorrect button
> event. One second is the next available setting and adds 910 ms
> to the nominal insertion delay.
> 
> Request pinctrl-cherryview before the one-shot probe looks up the
> interrupt GPIO. The client driver supplies the trigger flags.
> Make the detector optional to keep the BQ27542 client registered
> when its interrupt provider is missing. The sound card still needs
> the detector for safe jack routing. A failed setup leaves audio
> unavailable until the tablet driver is loaded again.
> 
> OpenAI Codex assisted with trace analysis, code, testing and the
> commit message.

Move under `---'.

-- 
Thanks,
Rong

