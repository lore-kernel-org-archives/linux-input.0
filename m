Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798300216;
	b=kc1mMIHjWUGH3/VtmVW5Yl92+7hzvL6/ATzsB0lC3cuXOFVTbihtT+/P2KzOyMHIuhKg
	 T984HRdjeSXTWk0j1RYp1CK79neDxBpWhtXLZXMrHU8OzKMId+6W97LmNPY5aklBcBOPr
	 SLY5w0qlgnlIuhHNOOAN9pEly1+Zuc27++ctYfWjVRzhxLA5kDXBnjBDdBuls3vkzB8O0
	 KHunV+E3Vf3oT6RvEfmkI5yINh7De6IjFH6TdajN4eEk8HfKzKM5xL55/MOWqo+0PUfpQ
	 AMzbyzSbOnDkraOcun48y/0tE3itxoMhH1s9SLcoRQm98wT12Xac6ZVBoXvv3PHWwVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798300216;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=v0HWJL8pdwTIbGbHl7lNzFXkLf9RlrJDK9O0vLnz5mI=;
	b=RkkdbA7u3sFP0MDJA0bZKjCi2bKxgZ7vmIAl6wxj2W1e59QpWOpoOYa6IFnU2+yu0fcK
	 zmsa9GYV2isQE4Xph8a3dITsvDHIU8o/PMJwA2yEjEeRCS/vDGlo/DxTDcZmFAGMpgOij
	 mNp2VRVnjIO7aMELTpZlsP18k1M2CfKtJieKV2bmQo6bWLvFWLzHOJ88RzqoyaxWuafSi
	 8vyOo5S36rQi4b8rZbNOalR4ZggGrOHyw0NY+QaOjX/XuTt4udRDIdYIcS/W9Pt/ZbSnj
	 gQmQduG1oxA+ppP+BF9Po9yALRNQMDxNYSb3YIij6EC/ZcKy2RlIpAump34oTAWZo5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNwAK7Fk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27D81606A31A
	for <linux-input@vger.kernel.org>; Sat, 26 Dec 2026 15:50:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNwAK7Fk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8E8D01F000D9;
	Sat, 26 Dec 2026 15:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798300215;
	bh=v0HWJL8pdwTIbGbHl7lNzFXkLf9RlrJDK9O0vLnz5mI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KNwAK7FkY6qw8z/JO95Yk8JML/N4xrmiu7XQifV1dgmrx2+Ly8mmCzKRAjMcLb3lt
	 aVZYvFFJJvg6tycRhifpMENVGew2x6xkn2N1QJ90cv0HZuVooNdEWwAFS+znPiyzEH
	 aj3ByEgcr5OEhxLwh85ZwwDa3E1LeK86dwfvNfeWhVEhskEKkABjEl0B5skmFlKfrF
	 8zbtPxyX4AsgGZv++E76b4zGWvOjghLzt+XsGbtIkkCrVKusDF0PjFMNPJ+TIR0DlK
	 NcItZSQXIWiOq/k0k/+oGSsZPD7UmnKWq+ULwNTQ2SUBfxFzd2SFADcND3/ajGW+7a
	 4g9GPIvrpZ+PA==
Message-ID: <sashiko-outbox-289076@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] HID: alps: validate report sizes in raw_event handlers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-input@vger.kernel.org, dmitry.torokhov@gmail.com
In-Reply-To: <20261226154110.1168615-1-congnt264@gmail.com>
References: <20261226154110.1168615-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Sat, 26 Dec 2026 15:50:15 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] HID: alps: t4_raw_event() checks unpacked 52-byte struct size
--

commit 7e639c048620face1f5801086036ccc90e4816f6
Author: Cong Nguyen <congnt264@gmail.com>

HID: alps: validate report sizes in raw_event handlers

This patch adds report size validation to t4_raw_event() and
u1_raw_event() to prevent out-of-bounds reads on short HID reports.

> diff --git a/drivers/hid/hid-alps.c b/drivers/hid/hid-alps.c
> index 19e40d402aa81..48cdc149d7f3c 100644
> --- a/drivers/hid/hid-alps.c
> +++ b/drivers/hid/hid-alps.c
> @@ -322,7 +322,7 @@ static int t4_raw_event(struct alps_dev *hdata, u8 *d=
ata, int size)
>  	int i;
>  	struct t4_input_report *p_report =3D (struct t4_input_report *)data;
> =20
> -	if (!data)
> +	if (!data || size < sizeof(*p_report))
>  		return 0;
>  	for (i =3D 0; i < hdata->max_fingers; i++) {
>  		x =3D p_report->contact[i].x_hi << 8 | p_report->contact[i].x_lo;

[Severity: Medium]
Can this check reject valid 51-byte ALPS T4 input reports?

struct t4_input_report is not __packed, so the compiler inserts 1 byte of
alignment padding between u8 kilroy and u16 timeStamp.  This inflates
sizeof(*p_report) to 52 bytes even though the wire fields total 51 bytes.

i2c_hid_get_input() passes the exact wire report length without padding,
so a 51-byte T4 report would be silently dropped, breaking touch and
button events on T4 touchpads.

t4_raw_event() only reads through p_report->button (28 bytes), and adding
__packed would also change T4_FEATURE_REPORT_LEN in
t4_read_write_register().  Checking
size < (int)offsetofend(struct t4_input_report, button) avoids both.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261226154110.1168=
615-1-congnt264@gmail.com?part=3D1
