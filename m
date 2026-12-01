Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796127859;
	b=F6v8ngv/qmtAFfwF+ahJgBGXIwStvFgFcrkQ9mCwFPBbvrX/xseuaCLoTTuKWoAsk07e
	 VcaemLNyWorJPS42Q3iRETBfu0tK77GsarXyvVd1cY6zXHR5BnuLj+Hf2NXW7GApiX8tr
	 xqOq+D05lpLE4dkbxyMWghhv9/qEYQrIK+ia061jIZfe2/rjgCRzfcAihpzhVcJNzNikP
	 BvEuuoeijGYwWQ2OpzzOLE0RBncrlm+9KsSF6qy5rDAX6nPMNkmbpAVlLcjN58hd9pvXa
	 sDiqWiFxaQYMIA7sQFPuoTfTfcoBmJBO+zFiT/8AIeeH6k/VivUSuGXsvpazhMxYf9w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796127859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
	b=WUIPgCQWmV5dtulyCaKhsEk9rZiVTU3vf1vo0dG7ACHpegpa+xJblyEc6oF8BQXjMNCi
	 WxcaJmXIzFKE6EzS22Bc5kXhvzoieX3Os0thGB4CPmeg9CN8ce92ouVAcM+FFhLcc7ECu
	 Gj2kbrAHr7oAEIsxD+2Iw3nUS0KNToUpdJETXw3jxTVRyd0UsX7Tm072V/20Ica4brhqF
	 rfEe5DXUCS4aJsljOoVWiS2clNQVdTCAzRo31nDRmpr3+QjQPoM3ZfhavAa1YWWiU82C/
	 VPUvKVot+rnNsdhYi7AWgs7pa8Nx0lY4CgBkC7DL9a1V2Dj3FBwCA9buIDJiwp76pWQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.177
Received: from mail-lj1-f177.google.com (mail-lj1-f177.google.com [209.85.208.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79AF9606A32E
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 12:24:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79AF9606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l81dnG30
Received: by mail-lj1-f177.google.com with SMTP id 38308e7fff4ca-3ab3cb83f54so8418831fa.0
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 04:24:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796127858; cv=none;
        d=google.com; s=arc-20260327;
        b=ruFfKDB1vTt7efWIY+yNHvARIxYDPGVYs4KSI5F74codl8nfAoO08S2j6xf1E5t2iE
         uqdr+VDUnr3p4nqn/DH3ampmYgQZ8JsUjJEnM6LGFZsK4BnOLEo40SY7Rry3N+5oJpp4
         hykFffSAlBnAPNkBETGSuMaSjaWW8Pxcztj4NLSaah/x6tc4PPEXgbB+24RSiCipQDQC
         0m349gn/81KBDwACYtwcHWyku7ul3fi6PmjTtY0CGNORiLbo+TuJ4wVsEWTOIbkWy4uo
         uHKD2eXS4w1Ua95ntyFYV1f+NDw3ko+Ampw++9FpRlYCPrGaftdhqUQSHMEMA2kjHp3i
         HJ9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        fh=w8Bv+wwwu5ya05/dApyW4an2CjCwESthkDxN2VT18oI=;
        b=d8Vho61XrtNTN+LNorbpp1ihxU4GSafrJoGUo2XDjWHqhMwkZeH7T4DTBZMN1337rj
         LHVfvRj/SrFmMGHp7UY4YDdDdoV+rczDOtrEVb4sUik9fRL0/OgBf3pnFItx4rs2undk
         5G+nkiXDt+h6KAWdVs8hTb+gKivdCKmOXH0Zy7gw3df4p2xhOveTSRvoolxMSB1TS9au
         XLG6JYKWDt6nePlZSvevHV52qwozUbrKIzD0tfioLW+YfuShBMrzzw5INRP+AmY+hXuB
         1bldN7gfHSXzI4UdzTqnCcPVh+CcEIhPpdecejIxh1fX0Qippn7/J6AZ+laE9EPhQfPy
         sV2A==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796127858; x=1796732658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=l81dnG30afRfbl4F1/NbrDaW+y1Fvkf0SVyhE/H6ec17iStQMwIGZ8d7eVXbxXMYo2
         dzuyKT263vKvlP9uG1OLMNOMw+IiQS6KtAo8Q5N7Wr4UmlUrbXabvgINVw61ovZkWoyP
         CCQKv80c5h1/NvQANkvSizcM9FPYWKkv1G/t0AFTS0W1+b7priO/AI4jdwgUgzwbZGWO
         NxINn3tcuriER4fJNrrZWn2alaCRasbsHg/S0EikS9SlHrvavNYAUg7zMraF84IvsxjN
         pH+FUAAWphy8C/ROAuc1IX5la4efAOqnF9Ktaz5QFRT4nMOMuuIFVe/YPI/7UGM+zzBB
         tniA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796127858; x=1796732658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J8jqm4X+EDNEVdZ+SDo8tv/kAlkeWnftTFLX/PYBUTI=;
        b=Mvdmlgx1d2MjawSTP74TXJvv1eqhRPRkQ8WLHC6Me6y/YQQKQ1yh2uVQYwlj6gCR5w
         jCcTaNVzFhv0xaWX6ugjF7/wSvGt6dWQbeg9Q5gWZltEYhCMxsZPqcrnW/A52BSiaLSz
         RMxGySfVKPo8dAgie7xRM0Tw3+SGaD6r2d8/tMmFuyqWQxWlwfWAxfOxFgmboZoKGVUc
         Zc/QhFVcYRjSQ6+elPuHprhKqogI/b8YiTFuIcZAqCUJ2j2j0mfD/wbdeH6V4FS5fS0D
         vjkI2/goX8yyY+ETVjR2+LgiomujNwUelZReu+48Qh9v4m6iQM3nd798OkVulWZwG80J
         mq+Q==
X-Forwarded-Encrypted: i=1; AL+hErEFpptElTBn+DaQgOBU5w/H6AhNX2UlMYNkmPs/APjKvnBD90B90nEMCRvlQZ2JdRlqh9F3bEyeWHt+Dg==@vger.kernel.org
X-Gm-Message-State: APuU4Z94E1Md6Wawn3ahmnb2JRJg1djmweSJpKglzR55bnYDSRPguGdX
	Y4ZLzdCNmGf3HRpHajb1KcLIA4it+tjrm3rN2w6ELbvC7eLxgSJ8bo0vuHLjAtghbRPtCoKghuF
	w5ozU/bGy2mE4DMwpvZVVXBv8aEzZVMw=
X-Gm-Gg: AZFdTZdDPEDtIfzzQgGxGbhwHlLntj386FreKqbz0a7mzG5y1YVgtq7FRYx4pCzD2KN
	jrHOxzbg0mFImsOPIBFrD0ssmZomljmuQVggeHbh44suNapKBn9elWXqAENmkZRyT4sZLCyp/Ov
	Sk4KGX66IvZtVCTg03/k9C13LK7tSVJKpRtBUeed9VmY2foFMI2Kf6ZBVmycryCZG71dDH23v6T
	+URECXcfde6z+2XtWbBn/bpIwf6QnztGVVgneRlmVpsmWNO6odrv5Ohdmof9NskeHyoxwb1gixg
	vJcPVwGflSKZBw1Wq1hEBkvRO1Ks3XT53mFl1WzOT0h7GXz7mKNL9x8J2iQTU9nQTP+Vqo+NtOR
	6UOir1dNjg+vkJ9JjXsor+jYViSOz8Hig1v1KqeVY1hgEGCZYeOcjE5G/OTirIYrukVCF4PkH+R
	aj9LeFzPhe7K3TdMCEClvsoUBADdH35rUT++VBFuXHXziQQto2PLimsTmzspxA0sYR90gm+8pvo
	AEUElksUFC55jQ13t9oMA/7B0Lx4aaWbCcY7nzyt2UL2eaDO0JYfScUyopyirjR2aw4RGBkA8D1
	V772poypWwZfQFlBCg==
X-Received: by 2002:a05:6512:4011:b0:5c3:3a8b:9e9 with SMTP id
 2adb3069b0e04-5c33a8b0c3emr5704295e87.4.1796127857478; Tue, 01 Dec 2026
 04:24:17 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261020-hid-lamparray-v7-0-47418b667b47@tuxedocomputers.com> <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
In-Reply-To: <a718cd15-8206-443f-bb4b-798f54cafb04@tuxedocomputers.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Tue, 1 Dec 2026 13:24:05 +0100
X-Gm-Features: Aa3M54ptYY6KzTUqSU2SLgdymXD1157QfSZQ6866yI9yikAyl4yoiNhMz_QA-GI
Message-ID: <CANiq72ne4Fs37BXwDM0qQvcHB+1k_Nzs1cAXsjPnPgADgOAOjw@mail.gmail.com>
Subject: Re: [PATCH v7 0/3] HID: generic: add LampArray support via
 hid-lamparray helper
To: Aaron Erhardt <aer@tuxedocomputers.com>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>, 
	Cristian Mazzotta <cmmazzo@icloud.com>, Armin Wolf <W_Armin@gmx.de>, linux-kernel@vger.kernel.org, 
	linux-input@vger.kernel.org, linux-leds@vger.kernel.org, 
	Tim Guttzeit <tgu@tuxedocomputers.com>, Werner Sembach <wse@tuxedocomputers.com>, 
	Hans de Goede <hansg@kernel.org>, Pavel Machek <pavel@ucw.cz>, Andy Shevchenko <andy@kernel.org>, 
	Geert Uytterhoeven <geert@linux-m68k.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 1, 2026 at 12:27=E2=80=AFPM Aaron Erhardt <aer@tuxedocomputers.=
com> wrote:
>
> Am 20.10.26 um 11:51 schrieb Aaron Erhardt:
> > Add a new hid-lamparray helper module and integrate it with the
> > hid-generic driver.
>
> Since this has been sitting around for a while without any feedback by a
> maintainer I think it's valid to raise the question whether this will eve=
r be
> merged or what changes would be required to get it merged.
>
> In particular, I would like to know whether this implementation is going =
into
> the right direction and what blockers there are. If the feedback is that
> LampArray should rather be handled by userspace, I'd be fine with that. E=
ither
> way, I just want some clarity to move forward.
>
> +Cc: Miguel Ojeda, Hans de Goede, Pavel Machek and Werner Sembach who wer=
e part
> of the original LampArray discussion:
> https://lore.kernel.org/all/1fb08a74-62c7-4d0c-ba5d-648e23082dcb@tuxedoco=
mputers.com/

Cc'ing Andy and Geert as well who take care of auxdisplay nowadays.

Cheers,
Miguel
