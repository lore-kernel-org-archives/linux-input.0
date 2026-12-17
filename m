Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797535790;
	b=ZlnDDCKWFtsBsF+6tAt0LmEjUJ7yk8NA1LwPSMF/ylhL8MmlkEt9xR4tDK+XSXykG2XU
	 hnSbg3Hi4E6loXdSajRp+tkYARW+6wgqUf8XBD1PVVawak+OuZRDiv7xevHCM+DG8+nWF
	 1W96ZuiVvDZHRK7eCYmhsczrN0doe1aUT9ZArJaR4Zd92fRGbiWcl2iojNpxKznnpuq1/
	 PdnepRrKqAenBLrh7a1xUQpNWoQV75TQAG6H4A5MDEcoutnYMiWQJYvvuC416nsbIGqxB
	 zDqRPhKFXZewyh5HFYtIxSTXt9cWx41t5LqrpBjYwC0BS9AWhlp5Z5BwW/mncT/pB2A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797535790;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Subject:From:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date:
	 MIME-Version:User-Agent:X-ZohoMailClient;
	bh=hzTMU3NJAZSaWMmtwZfngfB5oFaN/sDXh92/pVrSAj4=;
	b=ZxFOmLwUDPuFlw13xZyi61KwjHOY3WgasPOrcOdegOckkuSVMSsRT0pxwtj35CCH7PKh
	 M7B+xRXqkd5aSOVsAyX4FCS2hVx4UfRQYGWJ8439B8lXRnhUEjM8LVQCor/6YOVTA90Lk
	 B4Vnf3SbhTwIZTx+bY5wblg8Jf8JKyLwNFq+xryAAp7u4uAILr6vBatJsixs/u5966rY0
	 32KwIoXLkHAx6GuLxd8BGShKTVlKwyLsmYk3JZm0RD/9lutcpzHzkFIrtOMB6WNox9ZKr
	 5R57TeIfX4jyBLB80yIfzDH2hAbUpu0yCekxejgogVlfUdLlvwrHdDage8KAi+f06dA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rong.moe;
	spf=pass smtp.mailfrom=rong.moe;
	dkim=pass header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oVfos7ud;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.11
Received: from sender5-op-o11.zoho.com (sender5-op-o11.zoho.com [165.173.182.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F48A606A695;
	Thu, 17 Dec 2026 19:29:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F48A606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rong.moe
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rong.moe
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rong.moe header.i=@rong.moe header.a=rsa-sha256 header.s=zmail2048 header.b=oVfos7ud
ARC-Seal: i=1; a=rsa-sha256; t=1797535770; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=hJ2pPFWiwPTQAoWrpyyobadXQtdEOzwRc9THgCbbBlRHL2uI/Y84e349bzNBZe432Owjr9H9ISEM6MfrZy6wOSr2efuhHJSGhSCQQDDXQEXXdaILMO+pViLTyODMFppWoxWuVmITNumx8xo6T9g4uA2ZFOafqN9kxoBarMAy3kA=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1797535770; h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=hzTMU3NJAZSaWMmtwZfngfB5oFaN/sDXh92/pVrSAj4=; 
	b=hAG7jai3UWAzS3X0BqMV7SwQSCaXuv/PkEIPZRY7PP+zaJ2bqnvnwHKAfc8qhP3q2HTuNAT32aE+68GN+suYVIBKMc9ZKkobnG56uvETntU2fXpOoQcZ+Z5mWi0lu4pc+bsoR1lNLf8wYJsq1uqljLlSWfRxrsyiL8l2meNe1Po=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=rong.moe;
	spf=pass  smtp.mailfrom=i@rong.moe;
	dmarc=pass header.from=<i@rong.moe>
DKIM-Signature: a=rsa-sha256; b=oVfos7udjR2wm6UFcND4onqt+9PNEH8q63L9T06mWJIQjcellCZKem3vjYjdSMBFrDVSm3f7pSYSyocIi5iGCXKbvcLJ/bhgbcakix0Gd3/Kez7IglWI1+Qdj7u1Pi36aasu1wPQaWMmv95KofGrxZm8H7eyeOEpeQAJzrx2CIKJuepvZC3Dz6L6Fo19Y1Yc2leLtaPOHlL3su2JsHfzKjYRoLY6bklKFSVXgmJ+qSEAzMBimbGI/LOcvjx0n8CFLF9688JVu8Z1cyV7mqCe0qDOvET3/Ko53OxiLxw1Q6UFjWWiPYm45CUkHgIVDT0LsA6ECsZtMLTEOMG4k14aiw==; c=relaxed/relaxed; s=zmail2048; d=rong.moe; v=1; bh=hzTMU3NJAZSaWMmtwZfngfB5oFaN/sDXh92/pVrSAj4=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1797535768829151.7314584855617;
	Thu, 17 Dec 2026 11:29:28 -0800 (PST)
Message-ID: <202b4e6fc00c89180490f1125e68fb838649f9f4.camel@rong.moe>
Subject: Re: On the hid-lamparray design
From: Rong Zhang <i@rong.moe>
To: Cristian Mazzotta <cmmazzo@icloud.com>
Cc: aczubak@google.com, aer@tuxedocomputers.com, bentiss@kernel.org, 
	ciro.pedrini@gmail.com, dmitry.torokhov@gmail.com, jikos@kernel.org, 
	linux-input@vger.kernel.org, linux-kernel@vger.kernel.org,
 rydberg@bitmath.org
In-Reply-To: <20261215235417.10116-1-cmmazzo@icloud.com>
References: <e2b475b209db1673d51da3b86b249443ff6a7684.camel@rong.moe>
	 <20261215235417.10116-1-cmmazzo@icloud.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Date: Fri, 18 Dec 2026 03:24:22 +0800
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Evolution 3.62.2-1 
X-ZohoMailClient: External

Hi Cristian,

On Tue, 2026-12-15 at 17:54 -0600, Cristian Mazzotta wrote:
> Hi Rong,
>=20
> On Wed, 16 Dec 2026 02:04:52 +0800, Rong Zhang wrote:
> > Thanks a lot. If you are interested in working on this together I will
> > happily add your Co-developed-by wherever your contributions are
> > significant.
>=20
> I'd be happy to!
>=20
> > Actually I am thinking about introducing a generic helper for
> > GET_REPORT() in my hid-plugin series, see
> > https://msgid.link/67d8f436a393757c594ffebd82f9cfbc33ebbb60.camel@rong.=
moe
>=20
> That would cover my keyboard too -- assuming it sends the exact report
> length like mt_get_feature() does. It might also be a useful data point
> for that discussion.=C2=A0Besides the probe contract issue, the
> hid_hw_request() path actually fails on real hardware under usbhid
> because of the wLength rounding. I hit the same LampCount=3D0 on Aaron's
> v5 as well. I can post the usbmon trace on that thread if you think it
> would help.

Yeah, it would be a strong reason of introducing the helper.

>=20
> > I'd prefer to reduce MAX_LAMP_COUNT and initialize
> > collected_lamps with `=3D {}'.
>=20
> Sounds good, I'll redo it that way.
>=20
> > - We need a wrapper between {hid_device,hid-plugin} and per-application
> > hid-lamparray devices.
>=20
> I'll start with the hid-core hook, since I need it before I can test
> anything on the ENE controller. After that, I'd like to work on the
> wrapper. Do you have a struct shape in mind? I was thinking the plugin
> priv becoming a per-hdev container that holds a list of the existing
> per-collection hid_lamparray structs,=C2=A0
>=20

Exactly. But please name the container hid_lamparray while the per-
collection devices become lamparray_device.

Aha! The latter was their deadname when I first wrote the driver, i.e.,
before the hid-plugin transition. My first design also connected the
lamparray_device to hid-core directly. We're back to where we started ;-P

> keyed by the application's index
> in hdev->collection[],=C2=A0
>=20

I am not sure what did you mean by saying "keyed". Are you intended to
use a linked list or an xarray?

FWIW I believe using a linked list is enough.

Thanks,
Rong

> but I'd rather match whatever you're planning
> before I write much of it.
>=20
> Thanks,
> Cristian
