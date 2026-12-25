Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798196880;
	b=ttAffDc89ggbr68EThWHtDCenHoDugGarBlHDd9yBzfNJJj1XKRZZJJe4mfo0biZ6nUH
	 vFxqyE40GdHkJkVAPg54WzZHCDxWelqedIz9wxdZ3PV8hGmW7eAy6bn3L6JJW5U8toZte
	 FScVKWBjvbjn36vM6CAIp1uipJwtFiLtIeXSfnxEJjZPURqvv+/BH3A9fy3cWQalzsCc6
	 RhRd+O2+RV8IIulHbp2Mw1M00dwZ0aRzJjA0SDan5w1HCBQ2fikvcjGJHfUTJC15baUqV
	 gxiVKxxQA+0T6xN0fsbLw1OS76vXAlB9ex4u80ImziwJdCPSu1KtBgHTNaIiPYKpA4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798196880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
	b=ObxRrali1bZudhFAQVTjMRyiAborzdwtyv7LRUu1w9hsX46SL/gfTHqZTeNodXXUXoG/
	 VqIR1uqiRiyu0FBz/fjoLzAqI3hEZC30Nw6XqQ+mq7/1FIayJ9pKi7lr6T2YnBcJjiRSu
	 EMAMe2S07N4goypcOBk0MsM5iDgPBloD3gcO06VxesQm99FRXwonqxxforrbVxjdjL/ve
	 w8uSZeo5CNHItP+hM9wcfPUbnYxS5Shk8DXHCU0TjpsQEDIMWyTVeznqwuvWB20S1kinY
	 Az+yTLRpZpvgWw3Qr9O2LCxzjgwSJp73UcUGofopNKuwAn2AXPdyxPmO/KGI79amMXA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi4OaJDZ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.174
Received: from mail-yw1-f174.google.com (mail-yw1-f174.google.com [209.85.128.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1905606A31A
	for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 11:07:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1905606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Vi4OaJDZ
Received: by mail-yw1-f174.google.com with SMTP id 00721157ae682-8b8fd3018cbso30368527b3.3
        for <linux-input@vger.kernel.org>; Fri, 25 Dec 2026 03:07:59 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798196879; cv=none;
        d=google.com; s=arc-20260327;
        b=h3khmvNywdC+jXoBX3DOuvBS4eLDn9+//rnEdDFzpjzWGTO2sFNKnVpiX79I1S/XdL
         gWyB9njzprou1mvOptLT75k97jLr1ILvl14WN+PMx7Hq6RgwhYGR78Wm7MJVUEzx+nDh
         KBTvma76RQcsvxSw17/KunHZfAKzs3jeYZFSExbvzi8l9ciDNHh3D+TSjwLMbAh6/VsE
         nvn8b8Ez2UlXDteX+zqVL7kZauBlcGDMoh/cokQn4yoctFEUNhrW4I158ox2B9xcPKxF
         XaUMurZINrH/geZnoPfGdDneQTvrVTRhWMl7SxSE2gHrZHptpIu3MkMjFxr7gjkoM3IF
         aHAw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        fh=Ce/SLy2N6wRjMeB/kzIMPyrxSLw7RXtSrqbnYgYPoAU=;
        b=gdoD5RyZ6xUtISMCwATnAXpqU1XWHyKYCCp3L4HD29Vo6zLZggY68yPtfHN1Movjq/
         fCqEQ0zTl+FNSJMTbWzLqU2saNKtD5x1FkGYujnChZMuVw3pDkVFOEDCF7m+lWkrWyt0
         ST4wG00/dCl0xbDw0JkLuKu2ZWxpBI337WLi5qBDCZs/UljWd8KrDNztVVHLyLrpwqP2
         RwwsdD/qiPtkyRIWr1iKz3G0YLWTuvxsflmqCFWNvr3E7q6GGz/zh4RYTiZqe01cJWL7
         y02kxP5zRPLd2WXA9Sd6Lrb0lPPSq5KAI5Eudn+2MkfoZMrlHgh9WnJu57iJZeqTcDRM
         ksoA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798196879; x=1798801679; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        b=Vi4OaJDZd7c4b3mSgU8UIXlfulLve4BhC/ILFwcafvpPX+E2TItzpT9+NBsrFT6XW8
         FMoyTur9NCsV8x9dHUdicIaXiP525CZnlt4+YmrLi4JY3EXQSZWWGe00alKQM8feAoiQ
         9BhZ2B71LnSYuyKlNuW6E1iwhtuWQllveR47Zbu0MGIB3oadP01MoSfMwTLJvUgY7k++
         glTFhj0167vZqImICFUJbLADuf5J894TMAuc4CR8yGCA9iz8xptW4ENbNalZI4d0PRVa
         ujSinxiysEnPjqNFuj422X6mbwaQH78Y8EpiKSOKj9RujGnPhV3SsDjbCXmRUcEwvBmh
         7zuQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798196879; x=1798801679;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Woa0Si6WV068G0wMx65OE8Y2U6w+WX5Jt8Fg0lRTraA=;
        b=AY/RbvqcI0PYDi+cs1qMGjBultVfdOA5p2Q4UvHccGBEsa00EsqujztZyq0DTwbjVa
         r1gF8PcXxl4W2j9qd/x4W0dZXUkXFyQ4nj2Q+Dne5sJIToHqGSjb+kY7KoQ0Avq+Yxt+
         qv9y9ETxuBat7sdK70+HgBdFmHHCXT7VhLK5WThAuHLZ+POFHrOj5BHb3DOq6pdGY1r4
         pj9IjOChsqRyUUedSCUuyzwvZr9bZPu9WLLPp1lilNqAQObUpD/VAoCMkK1ZcTrEZqUV
         4rYm2Y1huokua7iAT9GZmbDnAsM/qiVqvYfkKrt72/ZN6bTwvf3+MGDmEGaREzNaf7QZ
         EUzg==
X-Forwarded-Encrypted: i=1; AL+hErE0QRlXZvglB7+8LTEfvYXQnrYhjxXAXHt19sxafurjj2q2H9DJYGvpVdFRML42fXVYDWx4r5O2X/7REw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGYo8wG7+D/Ll+kZhIznHO4AWLg0gxHD9Wqeq/WM2nCeZjDwMZu
	QRkUkXXLTQWnqjW9miQChQLVUEYgcIG1DT4IhEpCbukoQvT1kqQN4LNUtBbgs9kQdATr1ent6u9
	oeVGZKGDLVIrEcqLEahmqDAVu1J0vZuw=
X-Gm-Gg: AZFdTZd55kMYhWuOISwKsCnHfuQO78BjBVAFobiZ2p43m1ye7cTHMp6NcXKJ4ELzu3T
	L0KNpdH8RKbgNZTBdJfIEEtdRvVdmN6siUUtUBqQxrC1AMh7g19dqA6/4YWLmI22e5nZ34YXxr3
	kMF/AJaM2P54SlBNaPE68WkGUnjGNESwZCQngxDSHV4Qn44O/vtGKt7JZBCpS0Eo4YO1iIIYw2C
	/YCNhot9w9rS4h5qOfcPU8Mx1gUscilRZHxeh1BB1qBjuV1b2+vKuYk2VGNS+siZVk0vu3CArBJ
	vpaUrxLYFTuKjFk0VLW/gTafJI2AeYcHWj0VazXECwHITH4tZJsEx+H+HkDvz/SAH+twwd337zk
	yLpdKWvu7ik7J2lxx9q5Qw+s4KCdNfE9TVIgs4NbqbQfLmkzjLnnt/79y7Ua2Mp0gviPYfqXDsX
	uXuTN6Zwq3mM7PY3hCgfyIy/vvnq3WTrac9+fZBdywV1ESme1r
X-Received: by 2002:a05:690c:60c5:b0:8b8:f2cc:dc38 with SMTP id
 00721157ae682-8b919386decmr40125417b3.62.1798196879000; Fri, 25 Dec 2026
 03:07:59 -0800 (PST)
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <CA+zHp_bnBpWbnU3nhFQYvubbAG58XDy+sfUP3DLJpJEYGcjxwQ@mail.gmail.com>
 <728ed94266ddb69bcfaca30d9fe23678@gmail.com> <CA+zHp_YbGLDNzascC7mDwS5u_Bag=kiV4Q_KB+tRbF=RWNr-Lw@mail.gmail.com>
 <65a3ddc61df62e23f8f8025ef7b63f08@gmail.com> <CA+zHp_bqDzJ7_WeYBS=CAPT1_qugm5FCyW2cOb1G=LaZdG5UZg@mail.gmail.com>
 <CA+zHp_ay7Rid02ouFucsuFtx8hhXMqX_0SVehn4Y5pgVgveLpQ@mail.gmail.com> <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
In-Reply-To: <9e19c0580e8466a7b4a8130661c6e605@gmail.com>
From: naor livne <naorlivne@gmail.com>
Date: Fri, 25 Dec 2026 13:07:46 +0200
X-Gm-Features: Aa3M54pdWThHL2hhGknPX-lw7Bgrpx1SOtUqOvHr70q92wYz0-vs3JZ8Jhv29tw
Message-ID: <CA+zHp_b7F36HeiKOMaUVz_NiFhW2M5X-pMiPAhwLNpFBFkMq+g@mail.gmail.com>
Subject: Re: [REGRESSION] Input: synaptics - ThinkPad T490 (LEN205b,
 TM3471-010) misses short taps over RMI4/SMBus
To: Dmitry Torokhov <dmitry.torokhov@gmail.com>
Cc: lovekeshsolanki00@gmail.com, =?UTF-8?Q?Istv=C3=A1n_Bosznai?= <istvan@bosznai.hu>, 
	linux-input@vger.kernel.org, regressions@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Dmitry,

Dmitry Torokhov wrote:
> Could you please give the patch at the bottom a spin?

It doesn't help here, and it looks like clearing the nosleep bit again
is what puts the pad in the bad state. Keeping doze_holdoff at 10
prevents that.

Your patch
----------
I applied it to 7.3.9 with nothing else changed, and stopped after two
loads because both were bad. The single taps were 3 seconds apart, as
before:

                                       bad loads   full taps
  your patch                           2 of 2      4 of 12
  nosleep cleared 0.5 s after setup    2 of 2      4 of 12
  nosleep cleared 3 s after setup      2 of 2      2 of 12

"Full" means more than a single frame. The last two rows are your patch
changed to keep nosleep set for longer, in case it was cleared too early
for the TrackPoint setup. That setup was fast on those four loads (about
0.16 s), but they were bad anyway.

Right after that I ran 12 loads without your patch, in random order: 4
with the defaults, 4 with doze_holdoff=3D10 and 4 with doze_holdoff=3D10 se=
t
back to 0 after setup. All 12 were good, so it wasn't just a bad day.

Setting and clearing nosleep on a good load
-------------------------------------------
To test this directly, I used the driver without your patch and only
loads that started out good. I tapped six times, then the script set
nosleep for 3 seconds and cleared it again, or did nothing, and I tapped
six more times. I didn't know which one it was:

                                       before      after
  nosleep set and cleared              6 of 6      0 of 6
                                       5 of 6      1 of 6
                                       6 of 6      0 of 6
  left alone                           6 of 6      6 of 6
                                       6 of 6      6 of 6
                                       6 of 6      6 of 6
  set and cleared, doze_holdoff=3D10     6 of 6      6 of 6
                                       6 of 6      6 of 6

Each line is one load, counting full taps. So a good load can turn bad
without a reload or a reset, and doze_holdoff=3D10 prevented it both
times.

That means the suggestion in my last mail, to keep the pad awake only
during setup with the nosleep bit, was wrong. What I had tested that way
was doze_holdoff: 10 during setup, then back to 0, which still works. In
my nosleep tests the bit stayed set the whole time I was tapping, so I
never saw what happens when it is cleared.

Your questions
--------------
> Also, on a bad load without the patch, does setting
> RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again

Yes, but only while it is set. On one load that was bad from the start,
without reloading, full taps were:

  as loaded          1 of 6
  nosleep set        6 of 6
  nosleep cleared    2 of 6

> do the F01 and F12 control registers read back the same as on a good
> load?

Yes. They were identical on two good loads and on that bad one, and also
on the loads that turned bad after clearing nosleep. The only gap is F12
ctrl19, where I read just the first 32 of its 67 bytes.

> does a suspend and resume cycle ever leave the pad in the bad state

I don't use suspend on this laptop, so I can't test that part.

What I would suggest
--------------------
Since setting nosleep makes a bad load work, the problem seems to be in
how the pad dozes. My guess is that it gets into the bad state when it
goes from awake to dozing with doze_holdoff=3D0. With the default settings
that would only go wrong on some loads, and clearing nosleep seems to
trigger it every time. I can't explain why normal dozing after each tap
doesn't do the same.

Setting doze_holdoff to 10 while the driver loads, and leaving it there,
has worked on every load so far: 20 of 20, including the two above where
nosleep was set and cleared. Would setting power_management.doze_holdoff
for this touchpad be acceptable? I'm happy to test a patch, or to send
one myself if you prefer.

As before, an AI assistant (Claude) helped with the test options,
scripts and analysis. I have manually reviewed all of the AI's work.

Thanks,
Naor Livne

=E2=80=AB=D7=91=D7=AA=D7=90=D7=A8=D7=99=D7=9A =D7=99=D7=95=D7=9D =D7=95=D7=
=B3, 25 =D7=91=D7=93=D7=A6=D7=9E=D7=B3 2026 =D7=91-3:18 =D7=9E=D7=90=D7=AA =
=E2=80=AADmitry Torokhov=E2=80=AC=E2=80=8F
<=E2=80=AAdmitry.torokhov@gmail.com=E2=80=AC=E2=80=8F>:=E2=80=AC
>
> On Wed, Dec 23, 2026 at 03:52:30PM +0200, naor livne wrote:
> > So the same doze_holdoff=3D10 gives different results depending on when=
 it
> > is set:
> >
> >   set at load and kept at 10       84 of 84 (14 loads, in my last mail)
> >   set at load, then back to 0      90 of 90 (15 loads)
> >   set later, on a bad load         7 of 12 (2 loads)
> >
> > So my guess is that the pad sometimes dozes at a bad moment while it is
> > being set up, and then stays in a bad state until the next load. If
> > that's right, keeping it awake only during setup (the probe and maybe a
> > few seconds after it, as in this test) might be enough, for example wit=
h
> > the nosleep bit. The firmware's own doze settings could stay as they ar=
e
> > afterwards. I haven't tested nosleep that way.
>
> Thanks for running those tests, that makes sense.
>
> Could you please give the patch at the bottom a spin? It keeps
> RMI_F01_CTRL0_NOSLEEP_BIT set across rmi_f01_probe() and function
> configuration (both on initial probe and resume/reset), then restores
> the normal ctrl0 value right after rmi_driver_process_config_requests()
> finishes. If keeping the pad awake strictly during RMI4 setup avoids the
> bad loads, we can fix this in the core without touching runtime power
> settings or adding per-device quirks.
>
> Also, on a bad load without the patch, does setting
> RMI_F01_CTRL0_NOSLEEP_BIT at runtime make taps work again, and do the
> F01 and F12 control registers read back the same as on a good load? And
> after a good load, does a suspend and resume cycle ever leave the pad in
> the bad state, since rmi_smb_resume() runs rmi_reset() and
> rmi_f01_config() again?
>
> Thanks.
>
> --
> Dmitry
>
> diff --git a/drivers/input/rmi4/rmi_driver.c b/drivers/input/rmi4/rmi_dri=
ver.c
> --- a/drivers/input/rmi4/rmi_driver.c
> +++ b/drivers/input/rmi4/rmi_driver.c
> @@ -115,14 +115,20 @@ static int rmi_driver_process_config_requests(struc=
t rmi_device *rmi_dev)
>  {
>         struct rmi_driver_data *data =3D dev_get_drvdata(&rmi_dev->dev);
>         struct rmi_function *entry;
> -       int retval;
> +       int retval =3D 0;
> +
> +       if (data->f01_container && data->f01_container->dev.driver)
> +               rmi_f01_set_nosleep(data->f01_container, true);
>
>         list_for_each_entry(entry, &data->function_list, node) {
>                 retval =3D configure_one_function(entry);
>                 if (retval < 0)
> -                       return retval;
> +                       break;
>         }
>
> -       return 0;
> +       if (data->f01_container && data->f01_container->dev.driver)
> +               rmi_f01_set_nosleep(data->f01_container, false);
> +
> +       return retval;
>  }
>
>  static int rmi_process_interrupt_requests(struct rmi_device *rmi_dev)
> diff --git a/drivers/input/rmi4/rmi_driver.h b/drivers/input/rmi4/rmi_dri=
ver.h
> --- a/drivers/input/rmi4/rmi_driver.h
> +++ b/drivers/input/rmi4/rmi_driver.h
> @@ -100,6 +100,7 @@ int rmi_initial_reset(struct rmi_device *rmi_dev, voi=
d *ctx,
>                       const struct pdt_entry *pdt);
>
>  const char *rmi_f01_get_product_ID(struct rmi_function *fn);
> +int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep);
>
>  #ifdef CONFIG_RMI4_F03
>  int rmi_f03_overwrite_button(struct rmi_function *fn, unsigned int butto=
n,
> diff --git a/drivers/input/rmi4/rmi_f01.c b/drivers/input/rmi4/rmi_f01.c
> --- a/drivers/input/rmi4/rmi_f01.c
> +++ b/drivers/input/rmi4/rmi_f01.c
> @@ -259,6 +259,23 @@ const char *rmi_f01_get_product_ID(struct rmi_functi=
on *fn)
>         return f01->properties.product_id;
>  }
>
> +int rmi_f01_set_nosleep(struct rmi_function *fn, bool nosleep)
> +{
> +       struct f01_data *f01 =3D dev_get_drvdata(&fn->dev);
> +       u8 ctrl0 =3D f01->device_control.ctrl0;
> +       int error;
> +
> +       if (nosleep)
> +               ctrl0 |=3D RMI_F01_CTRL0_NOSLEEP_BIT;
> +
> +       error =3D rmi_write(fn->rmi_dev, fn->fd.control_base_addr, ctrl0)=
;
> +       if (error)
> +               dev_warn(&fn->dev, "Failed to update nosleep (%d): %d\n",
> +                        nosleep, error);
> +
> +       return error;
> +}
> +
>  static ssize_t rmi_driver_manufacturer_id_show(struct device *dev,
>                                                struct device_attribute *d=
attr,
>                                                char *buf)
> @@ -441,7 +458,7 @@ static int rmi_f01_probe(struct rmi_function *fn)
>         f01->device_control.ctrl0 |=3D RMI_F01_CTRL0_CONFIGURED_BIT;
>
>         error =3D rmi_write(rmi_dev, fn->fd.control_base_addr,
> -                         f01->device_control.ctrl0);
> +                         f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLE=
EP_BIT);
>         if (error) {
>                 dev_err(&fn->dev, "Failed to write F01 control: %d\n", er=
ror);
>                 return error;
> @@ -587,7 +604,7 @@ static int rmi_f01_config(struct rmi_function *fn)
>         int error;
>
>         error =3D rmi_write(fn->rmi_dev, fn->fd.control_base_addr,
> -                         f01->device_control.ctrl0);
> +                         f01->device_control.ctrl0 | RMI_F01_CTRL0_NOSLE=
EP_BIT);
>         if (error) {
>                 dev_err(&fn->dev,
>                         "Failed to write device_control register: %d\n", =
error);
