Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798167819;
	b=RiQZT15jfn+a0hOOEMaGLvHJQKqlMrLBQaclkc92RtXIhS7ny0+C+7MLuEADxs2pFexS
	 zkvexD9IkLSAx32YZdM/wxzV4K1a9URmUBtLu81mO0cxyIV9OcNxAOXsMzY/7P6i+zP2P
	 K8Nksz3BxHsiHbQxI6TroIkaOe5aw+Iyb7bFjwnzeant8+hxPeB4JQUzBC5pzOJwG3eiD
	 x+vJr5XljZYNJojKOHj+C018dZ2jFScJKgzj3TLOHNFK56Zp0oiAUduKVbcjHp67YYvfy
	 saomXZIeAoDw4T+1p37pxK3E+jZCrHdLCzvUb2T6hPEJSBYGEMK7xAw6OB1KujKIzSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798167819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
	b=HorKNhJ1bH9yyJzWDxpIElgBduaN4PJ9aPm2NFsRrVvZXICxehNlPOfVBZV3AYHG+vLw
	 1AaSceOFtXzIhkio9GVeT9RVaP22whAbtCU82qy/f3neWh5QA/DTmsIZgoSxRo6r+kP/U
	 gLuPa13oXOdzwVl3UJSHML4rMFWhmyirKw28anRds/bQUY2XEoUmpEYQYrVM6hg6CpLvO
	 7Fvu0T2cBENTMGcKPJoDQWEkQb1R5pNXXUuX2Xqtyqz/P3Htafz+77Kx+hgg533KYc4Kg
	 K1uhoRtQ6DK9ggBoLbJR0uiAipGk4O2v5OHS1gDr+Icyiu05lkrD5ica2/aQgCRaMDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI;
	arc=none smtp.remote-ip=74.125.82.43
Received: from mail-dl1-f43.google.com (mail-dl1-f43.google.com [74.125.82.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B514606A320
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 03:03:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B514606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oLvzbMMI
Received: by mail-dl1-f43.google.com with SMTP id a92af1059eb24-1a2761c69fbso6008724c88.0
        for <linux-input@vger.kernel.org>; Thu, 24 Dec 2026 19:03:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798167819; x=1798772619; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=oLvzbMMIQN85VpsB6YHC5z6oeeFEWMH66ZIAZtcR4fS0OsaYnl1eZi+5pLx3/4AnNi
         NdAaCgR2FWKDF45LmKmnS0uZaCdL1vuaokWXzMGA9furUGXIeZD1nWR8swif6zBDkgIB
         0WM3/WkQGQBv+uw6bpYEGw8DLWhNXoUsmBsFHGMgPiGsuqmxoXWRurPvAqGY3y98FmRq
         KFus/uJGQMKSjTOUalQdfQORTiaWOuv3MHYpgwlrTK2C3/lTBdaiVZbKQNvN/4Fa18B7
         hi6mfIcdPY5PRoUdc1PdKVoK1JF0z/Ee/UI/0ddngL+XdoSnCwQbi63w4U4SvnVnrjGf
         UaBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798167819; x=1798772619;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ngB1rCfknLzf6E5Z/89QVhkjDJgF3cPIeHnKcPHPFiM=;
        b=sFCv7Q4tJSyp4aajUFut5awOxtnX3Dagky2WhYh8sAQAeftiFzg89W2ZS38EVakHkT
         mUdFbzXR08nsMCQK1l946maikbK6D+wBIE9YiNC59y8w19aTKagZOLtOORw7ZrxjTaDv
         PqKnJ/PUUtpT6DCVTox0TAtixVvRMJQPwsWYgIlkT4lcYIwCnAVSqhRSsn4r94iGM7zZ
         YmrWg7nhzVz81ztiAly6xyu8TFAYLpUU9E3cXRCjZofXqa5+90kzF8Q/HSEfg0+XtzS9
         KqZ0a77OBptimCdQxWsllSJjQNdeTBWwuELpgiCVRjstymjTAQsu4qO8guYb0ACsgZSK
         K33w==
X-Forwarded-Encrypted: i=1; AL+hErHMvW2S+yrOej4e7CbORgRbEuPgL0GnFFBmBaPD51LH458DhqOQTjionHBk636pXVDzCqPmHjww0CPeqw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVS/dDL8qPlWkS+3wmqWYlSN91KCVvgZ6uozmtQRvvtjjp9gL7
	ox/qYzBtT1c8pUQlfbTNhalX3wanjPorCwdz1fZhAmizG9mOz9rkXVGi
X-Gm-Gg: AZFdTZeC2edneXLTVErDx7Qss6GlyPDzfJCONMSvRO1rfeOC3PQYsY3vxuOO8uNkJZb
	nf0jFfUKMh7yAYruaVJ53FyruA74J+Lu9/pl2gnUtoLM4oJ7op/rHtXUCMQM1rLCyjHNPk0CMgU
	SQSc07G/FZTgo/T+u3E5asuM4jEBdu9xPPSclVyTaK5fm43zOEb3iXzN0MY1qXovtOpfgP2FrpI
	TL3TotVpZ2qhsiVtIF0UXIC9Uf2U9Iy1QlhYZleTf4OWnESw/FJkhC/liLA6rGXBbIVVOBKNkti
	skgr62n3Rqc5qIFRjESLMZ+ItXXzky87Y9m+OXOvLgFJJDBsVMAxuY3bCgpab5cyGNw5els8Sbt
	5BEgDgo1tcHBTtEKRjmTXfLoVGz4DVma8ilh5bwJGF9yrSPFhipLFUY/qvLjy6zbawTI7NnwI2/
	rx2Z9Y7oKvspE/2t2WSdl+X+XnKQSql4WfQf6G/enPrECdML7PypjQidWsBkmohkbVeFHgXyQwZ
	Ofn/R0oCY8N2fMMKEf4yXVQ/JWYH3Dky/EH2t40fmW8bNchvYhxGF+u3jYw5sl9vyPiTc7tJFl8
	62zv3whxI8z2U0+30HxqTnuPbW9NXwPfdofYnwUC0W4CMbJvPvmmrSkZG1Lz5HFQm9j8DQ222bJ
	tWmCY4R8DgH3z59o=
X-Received: by 2002:a05:7023:a56:10b0:1c6:e976:ed8e with SMTP id a92af1059eb24-1c9b7132dd1mr9504149c88.13.1798167818549;
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Received: from google.com ([2a00:79e0:2ebe:8:1c59:69ec:849c:eba])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c452cdfcaesm44500362c88.2.2026.12.24.19.03.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 19:03:38 -0800 (PST)
Date: Thu, 24 Dec 2026 19:03:35 -0800
From: Dmitry Torokhov <dmitry.torokhov@gmail.com>
To: emcp@enser.io
Cc: Bjorn Andersson <andersson@kernel.org>, 
	Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	"Jason A. Donenfeld" <Jason@zx2c4.com>, Matthias Schiffer <matthias.schiffer@ew.tq-group.com>, 
	Vincent Huang <vincent.huang@tw.synaptics.com>, Abel Vesa <abelvesa@kernel.org>, 
	Casey Connolly <casey.connolly@linaro.org>, Loic Poulain <loic.poulain@oss.qualcomm.com>, 
	Roman Vivchar <rva333@protonmail.com>, linux-input@vger.kernel.org, linux-arm-msm@vger.kernel.org, 
	devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 1/3] dt-bindings: input: syna,rmi4: Allow wakeup-source
Message-ID: <ay3dAJzdUfa4_BuZ@google.com>
References: <20261224-b4-rmi4-wakeup-v2-0-a8e05f66d2ff@enser.io>
 <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>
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
In-Reply-To: <20261224-b4-rmi4-wakeup-v2-1-a8e05f66d2ff@enser.io>

On Thu, Dec 24, 2026 at 03:22:23AM +0000, Erik Peterson via B4 Relay wrote:
> From: Erik Peterson <emcp@enser.io>
> 
> An RMI4 touch controller can wake a sleeping system: while its supplies
> stay on, the controller keeps sensing in its low-power mode and asserts
> the attention interrupt when the screen is touched. Whether that wakes
> the system depends on the board, which has to route the interrupt to a
> wakeup-capable input and be able to keep the supplies on.
> 
> Allow the common wakeup-source property to describe such boards.
> 
> Signed-off-by: Erik Peterson <emcp@enser.io>

Applied, thank you.

-- 
Dmitry
