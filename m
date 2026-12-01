Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796164137;
	b=dBJDmjtbWfIfp2U+GMdBg+BnJ5C1geaGloZKJ4DF6cQUcbRwJU1AuFU6TVC0H5+Qs+6C
	 xHFy9cHXT2sqcw1Gs4d/pLxQdkaI5RT70cSKITN2WzEtdBfizFsbSDMeDgSIu7vqLYXHM
	 6+rU2U3qX9bI0xBqDaK4bE2ieAB4T6qBUQcBoLavcDmhikbuvvGEgeXqKiU+1NBmhUsE6
	 Qpaj7+7e9cYdqpCkvPLCuXFg+MtMbyjMnhIqGWjOXc4ert7K3L19prB3MA8FTXkvqLEth
	 yUcdhRfnIbMKwF0YFxgf9Z79BBH7yAHNEMherS2NIa2RktNnEHoTRPRYdS3UNcXPZmQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164137;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
	b=ReW3Id9fqKpXWYz9NmHjkbsM38SwktOcXbAJn2bV06hDRVnmyBOhwHZQlp0ZBtVhW0qM
	 DYbbCX79N1jY2AcCwxPtkel4PrJsTFhlDrleZ7QkFuXiexHmlTsOTxAvVWAPxTGSs+cQb
	 tB0/jIeGtFVptqaK7tmEyIqqhcv82/JeYUhBGZAsdv2VrdqmlwjHH0TYoZHpl/vaMQx8t
	 5cCgL+aP13pbyjFX8vxaf24i6Fcs9vpYESmRiAroa9KwuaG4KmR9Vrr7DWramXreACK9p
	 we/AOifhnthTZbD8xKCL8jsQm9Y0ijZYdNghMpSDZc3w2/9HxtN9Hsk0EXu2g+Fu+Xg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.44
Received: from mail-ot1-f44.google.com (mail-ot1-f44.google.com [209.85.210.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E18EA606A322
	for <linux-input@vger.kernel.org>; Tue,  1 Dec 2026 22:28:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E18EA606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EVHuiBmd
Received: by mail-ot1-f44.google.com with SMTP id 46e09a7af769-8633b750a12so5630989a34.2
        for <linux-input@vger.kernel.org>; Tue, 01 Dec 2026 14:28:56 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796164136; cv=none;
        d=google.com; s=arc-20260327;
        b=MffvRWc/p2n1wkwPCrm8b/Ap1d921xoy9NWlSmbul3M3IoPiqD4P0FuwgXRGc8JubY
         p4ecpCdEjXzSwLFqyzl2zfwCJRmrFlF0p4Biha1lP//f4avvkhUQfopRgM7tZWusWgaQ
         JqBJklOnHJWpJ2kW8uNkqYMrEMy+UfWJLbVHyK95SkhQz9dAidlX/JmeTsoiiQESkibg
         jsOT4kM5dcNcxYtFxy33YrPZxn5ddyjs6JLYGOSKYeBVGPowphvuRrIk37JUApTiG/Nd
         LW3eoPm0NmmvtQ14cvH5ephv1OYrvv6HRGOkHKLcvmG8yCeXXnF6wuziRtHAxMZFI52r
         +w5A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        fh=D2BEHOSaLWI+Ie42DDqOAOmCGjCRrxmjz5tMKwlnpr8=;
        b=SQ4cC9QZUxKrhVzpBRaoTHGc6peJrCjT97pnkPw1vnRktb8afNT0aJmjGK6MA5z+ig
         crBc/ONCjdxf0CBNun1po9/Ajz7FOj7BPOsendf6kZB6xd+FRuKhVCOlH47e+Yh3gTkl
         bajPHM90mUncwFvg8Mb62QmCAYjHY7AZFGCWesfMPY2qrm2rmvbWMqX1o3z46mIDjsta
         Mde8+uAJ+qUTVd0mVoit4M4S/HDi5lOOgmCb51uKVl+NqjE5sAG7suuq6fc7/cPP5xDI
         ASiXmzaYTfMNLZ9l5ow75kp9KK0swXcfaXYSB+6Lyk4bxcpcYxkNFzU8fZRTGST8/iVZ
         YOag==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164136; x=1796768936; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=EVHuiBmd4x/Ne6DWE4FfCHuHtaQmak9e64hvDvC/Uz4kaTAfHd8KaVNO8TZBqxf/Us
         TS1Gmv47lzwBjH2u4/SjAeHQk2HR6q1Oo2XDuj7r41g3jpnXVLw4Id4fcdFr3x/S5lgg
         1LwDtaCZ/pyiJPjetrH9dS95CWcH73gSO2LhxzsLPX9sENAlbIvKrU1oG41CqdzHYm1s
         6StoKWOdhbmNdnIooV+heWMYjiwXfQSJNbnuU7a+nphOBSFys/Zy0igaBMqA738J55PA
         0gIDGwBDupRzSTkHdjcBLTuwEmFuuaOTAeJmTdOw8PauwINT7gOxvUpd1B3RzkiHj+np
         IOkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164136; x=1796768936;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VB+5tDKngpFyM1eHKinP9Pvq6XyjBt9aNb6Y+9zXD14=;
        b=YBPSIeo0N4mtgCTTHptln1iPEzk19pFYy5kcC715vPu4uUl4YHNnZCxKI1blTBK8qm
         LjAHiWrOCfsuMU9Nir9wRbWpVdiiA0Y27nQd4WGPuijMNEPEGcXW69NsCcp18/LwRENK
         WwWNjy63idedNdP52SbUFUwk/U2tp9xCnZ/xEvsdNohEXMQKC6OmsvEX56c2pziJweMP
         +KZbpuQ+7QbF7bujA4OwAeRbTkOkglfSSB43ZlUmibbzYbXH7E0BdT4/9LMXDou44fuD
         8Yi2x92RrNhtMdT/Uu4X6rhBuR5e0e8/jJYSHDjRhR+7+uJ0DtU77VR4l3TiapkJWGqO
         jVDw==
X-Forwarded-Encrypted: i=1; AL+hErEFdhVqrUov2mv01Wwr1eq3C1/atyyXh+lo9BMWFLOjL+EZPtS+PLKKPxERspoTecyz2BN+JaAnATQ3mQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z9r+diEpMimQfccyH8uN4JqFWM0kuV2/u6f0n0bkZoxk8MraEd9
	EasWKJbGGfsylTIotvyGrT7rtL1ul8dmmhGlW3OdjnxMmvkJT9zWAo97EI+wcVQuyFFH5jbRZpZ
	Fox2/HV4mXyt0YM59qi3xdJpo4BZTTfbdza4m7NghunwX
X-Gm-Gg: AZFdTZcREMxbtCYvD2V50WSw3Avks9u044x8FHHvgGqzlEjdcRky3yCseAwRnvqgxWX
	e2Cc2yVXGNzuyr/z+Emaj5VK7tMpDjcHDR1W6rA1HJYIiE0xdf4ZNZcqy2BzAh4DeoEu433NG2q
	gZhCYZp3i5+si+nQCGHzrgyMZYdbpQ4bZ10c1ilc4SJPh7qgKJwSIyhzOLDCzan7qA4e0QBywkb
	d7MnzPYc39v8vNUJnlSg/wyhQu4nKu3eJvWPf3CBjUYGVNic8D7CuO69e71/h5+xVO14V1TknW6
	MkoFO8ca7RC14PjuX6bcrthUVLODfCKWa2NWRyJmD/w/CCb1FdJooixi2AHctSvnflYwNh56I5j
	brLcU3pqS7OO0FVr34wCBkR+LizdMPFtuPsHG55UbzS6mZweO0biTUqUKQfNfNqRY0iApltqVQX
	AzqMijcinNz9BfVOUv/U+1l6uPR6vcqh7LT9wAJaguEjN8
X-Received: by 2002:a05:6820:2ad3:b0:71a:eb63:f390 with SMTP id
 006d021491bc7-71b39504caamr26443326eaf.57.1796164135856; Tue, 01 Dec 2026
 14:28:55 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261018205711.168291-1-mikhail.v.gavrilov@gmail.com> <877bjdai6n.wl-tiwai@suse.de>
In-Reply-To: <877bjdai6n.wl-tiwai@suse.de>
From: Mikhail Gavrilov <mikhail.v.gavrilov@gmail.com>
Date: Wed, 2 Dec 2026 03:28:44 +0500
X-Gm-Features: Aa3M54ooDWPjn1wMvrnU0SiyeRvOwTo1dWfmQjfL3RPrGIYZzb3Y3_YRWvKFSUE
Message-ID: <CABXGCsPhMF8PsP0T-p09Ao_eBvMAE9DM2-2ug+XTRF1kcrA-qw@mail.gmail.com>
Subject: Re: [PATCH v10 0/8] the Topping M62's and E2x2 OTG's vendor controls,
 on the component framework
To: Takashi Iwai <tiwai@suse.de>
Cc: jikos@kernel.org, bentiss@kernel.org, tiwai@suse.com, perex@perex.cz, 
	linux-input@vger.kernel.org, linux-sound@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Oct 19, 2026 at 7:17=E2=80=AFPM Takashi Iwai <tiwai@suse.de> wrote:
>
> Mikhail, this can't work for upstreaming.  You expanded your series in
> the very last day of the 7.3 quite significantly.  That makes all
> patches mandatory to be reviewed again, and it means that it's not for
> 7.4 but for 7.5 in the next year.
>
> And for 7.5 stuff, now is the worst time for review, as the merge
> window for 7.4 was opened today.  So either have patience for the
> future, or try to fit with the kernel development cycle.
>

Hi Takashi,

A gentle ping on this series for 7.5. v10 still applies to your
for-next without changes.

--=20
Thanks,
Mikhail
