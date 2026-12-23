Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=84.247.164.36
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798059854;
	b=qZG4sXUhGJYyAdUUWdhz8JFfSp8wBLmtv/UhOwK7/ulQNM9lOIN+Fqc/DyuMqm/MhycO
	 FA/0tYMeZTJoalzbfwiojsqU5WZ3UAK5mWVdsvnS9YHH2H/acXQOu59KNhOM7x8PFmEzE
	 I6RsERBJCBWqIJx8S8mxwF5ByH+/FH0J1VOaYRn3+kUX6LXAth6XLRrNdWAB7DygEbwc+
	 LPXYQ1YFaAFACObDFcHMi6qp4tGsEW7tGVNdWduk7/z+hnZoLTVpsV0Do9B2Ob1xO5n7L
	 pZyjSeCnv2SagKEA4zM+m9nTi7QQpK57rMv3JKwZHvVhJfMU/4rrPKg+cBaGcbZbVlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798059854;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:Content-Type:X-Last-TLS-Session-Version;
	bh=uqGRKl++q/OKCFepe7DjU+C67ZE90/729uzKVUdozLs=;
	b=e0eXPxGumd7h9PsP/5RbKCo3SWOjkgi0kUoL0TSIeGvjVmbz8984InymCj1yux7yIy5c
	 /6IBV1g+20wrGMsV3yi5i4PpNiVUPWD7ZhI8FD4piJC+LrojjTUrBfBhlvVzgXFNGcXo+
	 hSivy5nmq1VDlI6XUX5Usrx3/7Pw0YIj0LPdBF/KGuTv8JXWn1A0F4benUj7mgB7Tc5P1
	 RINXy6Zq9mvx4l5TJr92F0jGf6YwBxuDsFNuLqtDWNKDh2kbfvFfa6DZW6/ojJsOGRWEi
	 TmXkkjsfrJLc19SjJFIw8IS4t7dY/yS14eb7s/zloPGiM3dS0fZkCjP+v96mQ16wKrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=koesling.info;
	spf=none smtp.mailfrom=koesling.info;
	dkim=pass header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Ydrpjxs4;
	arc=none smtp.remote-ip=84.247.164.36
Received: from mail.koesling.network (mail.koesling.network [84.247.164.36])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0564606A31F;
	Wed, 23 Dec 2026 21:04:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F0564606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=koesling.info
Authentication-Results: smtp.subspace.kernel.org; spf=none smtp.mailfrom=koesling.info
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=koesling.info header.i=@koesling.info header.a=rsa-sha256 header.s=dkim header.b=Ydrpjxs4
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 3F5551320F85;
	Wed, 23 Dec 2026 22:04:03 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=koesling.info;
	s=dkim; t=1798059844;
	h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=uqGRKl++q/OKCFepe7DjU+C67ZE90/729uzKVUdozLs=;
	b=Ydrpjxs4V536tB3uwH1JDXIr3lf2ngV7aPXw5wyXQ9mZxWSkMCUGnmHhK1Bl/wJKOZJqww
	a1bF+Js+HkwjKa9mwwoMBGyggTrGNrKeADwz1vJywYIgTJVVIPCvgMbuGhWhhzJJKve5aP
	pGnE3UhFH4iQZJlrHxeMccBREQfCRAeNGnucWBEGVvzKAy61GuCJ15RflHz/5tav+Fk9bm
	dRGQG7bLcTp6nFQL6QT/PjNiOSicaVh05dXurNuavOk60MPFKjSU2DRxPvhnHxfAWktW/4
	TfURiEnpfHZMIlhHWTOXnl9loIigbCDoPG2qtH7DhDW9vXAfRg45OGnwM9Mmgg==
From: Nikolas Koesling <nikolas@koesling.info>
To: Chris Heath <nedlinin@gmail.com>
Cc: jikos@kernel.org, bentiss@kernel.org, linux-input@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH] HID: pulsar: add ATK Z1 Ultimate 2.0 and Compx 8K dongle-L
Date: Wed, 23 Dec 2026 22:03:54 +0100
Message-ID: <UQItjdutRuCFS8wFtQltjw@koesling.info>
In-Reply-To: <20261223202033.30811-1-nedlinin@gmail.com>
References: <20261223202033.30811-1-nedlinin@gmail.com>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 7Bit
Content-Type: text/plain; charset="utf-8"
X-Last-TLS-Session-Version: TLSv1.3

Hi Chris,

On Wed, 23 Dec 2026 14:20:33 -0600, Chris Heath wrote:
> The device info is 01 13 03 00 when wired and 01 13 05 00 through the
> dongle. The driver does not know connection types 0x03 and 0x05, so I
> left the type out of the model name instead of printing "unknown".

Since you know that 0x03 is wired, please add a constant for it, handle
it in model_atk() and include the connection type in the model name, as
for the VXE R1 SE+:

	"ATK Z1 Ultimate 2.0 (%s)", con_type

0x05 is not needed here, as the dongle uses TYPE_COMPX and never reaches
model_atk().

Please also move the device info bytes into the changelog, since the
notes do not end up in the git history.

> This is my first kernel patch.

Welcome, and thanks for the patch! The rest looks good to me.

Best regards,
Nikolas



