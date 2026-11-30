Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796038616;
	b=RPSnEq/r7tTjMIOpERKBKu+o+W2SUx+/WkxxNxJxk74RwHIAe9M+yTWXCVDi1WdQvKEk
	 0q/ugYitdzoL/pC0TFskJPYnkZ0skhkEbMy5U0mUP3djoHmB7jRv99j/mArymklOF6OQ3
	 EqZS4R1hxkQ1xcO5QNdJaOWN+1nkV7WMQ6PI6x9N/y4zJT/6hTZxF+Ndmt3NN40eCdXSw
	 ifJY4CMlJPuJR/tJ6Plht90NPeoGMtrNzQhL8+XpGseR5hD95UJXbJYhEq7ukG3nQ/43A
	 /ye59+T9u52+s9tTIea4Et1geqByyyLKIYAzLvQm2hNdfJLY7jqDrtIWV1gtYugmPcQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796038616;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
	b=mJ45HZy1f78KAZ/Qtg8o2tcOaOiPVbK2SF2kayzDxbx/pMsPRVVv1R1cYS9VtgM+cSto
	 fqQJCmTxUeRWD2DUdY8beK/KoiW2X2JGc7b+KMoKyBQhPXwZGZ9DctfC6hxAKnNBqtZ9/
	 rVfu+rJ4x5gQ35oS/tWThrWfjtVeVeL3dJnRVMGKbZsVRGxQpAkTprab1eTTwD/WEl8JW
	 IJFKhhkNZmdg/jMfqHeXtwEi1ywY0t9yDfVC6hUIpGPumMp1docprv/ox83vMRVEoCKyc
	 bLHFdOtByXLWLhjalviUiRrKQKQkUETiL8h1qszEjr3/Mo7Cx6lv0x8LUPu7qp6qkPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92357606A32A
	for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 11:36:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92357606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=A+mWuGbD
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bb6ba3b244so105913285e9.3
        for <linux-input@vger.kernel.org>; Mon, 30 Nov 2026 03:36:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796038614; x=1796643414; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=A+mWuGbDASlzie8GA6dU2lhlX7gW9v0P+KF+v+e51TkuqZWEu1FFCBU9dD26LggQKc
         nJfjRBY96dm43w9kHuiwXDoJKW22wdYzq91QAjZRD9pwtEGeSoisDxhLKkVYKwWug4Vh
         YPnC8bgh2dHdggODOdyKWzRrjA4T5a5AWbIwebY2Kg2G7zK3R41wiz0hGIoyCcSG1a9X
         GtVvptCFwNdnEjgEkddn5+p3swM72DDDFHEZkEj77nQKISnTw70nYdztVlHsJAB2l8Vn
         xBudalaj2qST5ZfcIam3biTp3/8AUr8ZBO8Zd6gJKN0EtbXgaKYNa+Yb/tZPcDQXGTeN
         vuGg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796038614; x=1796643414;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kZWrP0v+uDsvBVfbVn5edN3tKoqM0bij3hMDnRc08nc=;
        b=q7DvqSsRDw54+4cp4/UIXtO0Vjy4EJdXGxgqtdmjgd5Qd+/EQLQncZawPUJ3p6CO8+
         SuQm6HsUzGnmVfW7a/BWkpGYE+VRQ0cRSe8WRHFMwbYBkQN+EMY+sa0/vQZd5t1W8dAC
         HYCHjGEoRiQU8gWVlo3iSmsVEVEXQ0du9Nx0sOCSQ5hRxs6BPHK21sX91A0HovPRvvoq
         7hI3/3D+GcWO23O5lV1qQfyhs3Yy7O2vS7Y2GwJwnytxnILg15KyW9sb63ROpZVK02Si
         2fKssp0MrhKZsECVewh6FCLPe36nB16A4Hl2Vhxaze5M5FLJC/XJ8nJg+F4l+mDRP8Dt
         Fc4g==
X-Forwarded-Encrypted: i=1; AL+hErG2q+lQHaJNyzpGsQjGma2aDI8K6U00xSYMQYqXhwzw9dwUgqj+3prl9BTbaTlt+gGikeDuaNyM6lS7Tw==@vger.kernel.org
X-Gm-Message-State: APuU4Z8YCrB7mES4v85LX0e6+sAU8YxuORfbkq7mj+/bZX3w339sDHMF
	cYhChXrGlqB+0HsELLD0nBNYXYAY+r3gJrX4IvDBm7uX2UZdZ3lmmv1F49bYazmt7/8=
X-Gm-Gg: AZFdTZfCi3T78PDa/MfXs4hmoBmQ3TZyzTrPpNun5f0OUTlmJGEbWqN+Jj/W1XT9gwO
	xcwadNPEx03lCm1W/EIBIHXMpNt5SsIIFA6vb7LMUbw6gQ/MYnZndonslEEW+x86gSFSP87M/Ti
	p4lh64CNoPD+qmKQXyBITq3iSttqiI7ewlhQwOMtlP0kf/wlyB9CoWFoyoiV1XUoFt3hjLuf4Re
	EV8s3lMdYl5I5jDBAAzpI0/mcfN0tIFoMhxizBbuVPQoIpB6ugIfBSaoFdpPcLBUR7AMXfJm1I3
	18ijTlL4rOQy2W0VbdBKWMffg/A2ecvCZeEiRvC8JLUMaDuVqejecxHTVcg+kY99r6m6Ynae8RT
	IrFhJVeGBW4eVrglaSr3LRPli0AyE32U1ApYrirPWB/sAg2TqVNYOzswrJrF9B/DUYB1LBNdXWs
	wCGgeof/Lta7vqlSva7ZF8ARwdfRBjPnJVtsq5ZjyXN+J+esdDE9cbqFqniP4/wy7WS6BzIEaLP
	h/9ZiSqSLGwtiSL1CH2wXVo0Fafi4f5hKwpmP4v7HT+ae9o3Bb/GH7kH4wuwuPTEkhNCFddcOC9
	P2ChM1drCoLY6whi01I/nj1zI8Jigdj2GVoZc+xUnjhbHnLP+8eaIkX9DboDanYVRXjN2hT/rly
	9Tk1rY6hnQ9aoM8E=
X-Received: by 2002:a05:600c:3113:b0:4bb:693e:4c8e with SMTP id 5b1f17b1804b1-4bb88816a53mr707595735e9.21.1796038613837;
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Received: from localhost (p200300f65f125a08387e7f7fdd460e07.dip0.t-ipconnect.de. [2003:f6:5f12:5a08:387e:7f7f:dd46:e07])
        by smtp.gmail.com with UTF8SMTPSA id ffacd0b85a97d-4ab65cb42absm63730491f8f.1.2026.11.30.03.36.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 03:36:53 -0800 (PST)
Date: Mon, 30 Nov 2026 12:36:51 +0100
From: Uwe =?utf-8?Q?Kleine-K=C3=B6nig?= <u.kleine-koenig@baylibre.com>
To: Alexey Minnekhanov <alexeymin@minlexx.ru>
Cc: david@ixit.cz, Dmitry Torokhov <dmitry.torokhov@gmail.com>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>, 
	Bjorn Andersson <andersson@kernel.org>, Konrad Dybcio <konradybcio@kernel.org>, 
	Abel Vesa <abelvesa@kernel.org>, 
	Subbaraman Narayanamurthy <subbaraman.narayanamurthy@oss.qualcomm.com>, Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>, 
	Fenglin Wu <fenglin.wu@oss.qualcomm.com>, Casey Connolly <casey@connolly.tech>, 
	linux-arm-msm@vger.kernel.org, linux-input@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org, mfd@lists.linux.dev, phone-devel@vger.kernel.org
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
Message-ID: <aw1fLOwUFsNHaanb@monoceros>
References: <20261130-qcom-pmi8998-haptics-v8-0-a64ecd72d3bb@ixit.cz>
 <20261130-qcom-pmi8998-haptics-v8-3-a64ecd72d3bb@ixit.cz>
 <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="udh3pwhezvgxghlo"
Content-Disposition: inline
In-Reply-To: <bc888393-899a-4c26-9789-ab75d4dc2646@minlexx.ru>


--udh3pwhezvgxghlo
Content-Type: text/plain; protected-headers=v1; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
Subject: Re: [PATCH v8 3/9] Input: qcom-pmi8998-haptics - Add Qualcomm
 PMI8998 haptics driver
MIME-Version: 1.0

[dropped David Collins from Cc:, the email address doesn't exist]

Hello,

On Mon, Nov 30, 2026 at 01:36:27PM +0300, Alexey Minnekhanov wrote:
> On 11/30/26 03:13, David Heidelberg via B4 Relay wrote:
> > [.. 2136 lines quoted unmodified (I hope) ...]
>=20
> Tested-by: Alexey Minnekhanov <alexeymin@minlexx.ru> # on PM660

Please trim mails to a relevant part and don't make every reader scroll
several screens down just to notice your tested-by tag.

Thanks
Uwe

--udh3pwhezvgxghlo
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQEzBAABCgAdFiEEP4GsaTp6HlmJrf7Tj4D7WH0S/k4FAmsNX9EACgkQj4D7WH0S
/k4hzQf9FhepQxtQmxB4UXyJ3iBVl3mdGVXKptvHjnwKETjSMblPGWAloQpdgi13
KrVQOOKLmM7jp9xzyQW6mdjO3L35ic4f4uDIJrCwNBkdaeg6w/JomcN7P+rOH0Re
1rdfYGYjLQNY1dYy/2MW+CHAIE+0hvY/1WvzRkKUTpQHhYtazp8ij3kQaz7E1vx4
imGkwvZCMdqlgAKYmM7rP1f4Bn5c+oU7c3E7XPApiH6/0AK8Au3PAq1XaEZ2Sta+
ZxRJzA9povvc5pg8lgMuRRXl7+89pOUuOQ3X4LzHDYS6B9EuWkWQcGfsmDZ76+ji
lT67C/zjNUHfKKgiwpF1UZy01oVYvw==
=+H60
-----END PGP SIGNATURE-----

--udh3pwhezvgxghlo--
