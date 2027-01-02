Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=46.105.56.136
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798918797;
	b=v2+2w7Id2e8yLSux56ZprU2qRnLn3rrQcvCxDZByOJnH32z+JMpPPzP74pjf0y0lGfDT
	 oOGXWdDVjBUfgCwFr1z3hfNTGF12zpa5tQdmoCFnukKMt8OOAOhi1RM6HUNZ1DY5FsKSi
	 CBoA+C2S2mBrnUxheoPvVbrv5281sNKNsKLKDePbv12yd5TJHvOKzd+Qd+/FtF1JseeO2
	 yFi6VhCdVQlD3xA0ZXna1QtlbZbaVLG86P+zOwmjSKSQJSsDt7FtXasYcI++rK3dcDyvK
	 RMEgfBmDUK6YVMj3LnMgLdLLZGKhaVKhnr8syp2MVHyE2Q4VLtMM+RH1mWd4mz2Ewqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798918797;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:x-ovh-tracer-id:X-VR-SPAMSTATE:
	 X-VR-SPAMSCORE:X-VR-SPAMCAUSE:DKIM-Signature;
	bh=wfui4/ZvUOi4TkcjKFru0zhsb9R6s/P6xEVdrQlgb4o=;
	b=APRlR2xBel4XvNLVwCBAYujDrYHdEpLo29vmrCyF5HvitJIFNu20UVnOL58AHSp9gPbS
	 7uOXjUy9iLP9f2jT8Wp23HAvaW7pczGs4kkrY1qVamOV6+1BA90TVjrTa93+PmiRBeutu
	 Zlp+tCUjZvqYxAXFI2DkhuVHSAWMAdmqiSHCQ3ztI+eFkkSP+d/IiKo33Dd1+M+EnZ4hi
	 ETIG5CUSJeskNepLUYeqizOgxShs9a3KoKmFseGhz21jX2rW2u1KvumU3HkbO69M6uvD1
	 uyh5KH3m4xZc6PulLXfsgD3uG6bfEatmzx8+vhEYso4Vn7Q6/OFAj6d9RwWAiK6Xxsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=46.105.56.136
Received: from 1.mo582.mail-out.ovh.net (1.mo582.mail-out.ovh.net [46.105.56.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9276606A684
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 19:39:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9276606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director5.ghost.mail-out.ovh.net (unknown [10.109.231.214])
	by mo582.mail-out.ovh.net (Postfix) with ESMTP id 4k1rc521YPz5vpJ
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 19:39:49 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-xs9jt (unknown [10.111.182.49])
	by director5.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 5B653100166;
	Sat,  2 Jan 2027 19:39:48 +0000 (UTC)
Received: from axos-project.com ([37.59.142.109])
	by ghost-submission-5ff4cb4fd7-xs9jt with ESMTPSA
	id Nf7+CoRSOWvzFQgAMIHAJw
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 19:39:48 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-109S003677ea8dd-7ca6-44e5-9897-8fdffdd30a00,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
Date: Sat, 02 Jan 2027 20:40:06 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v4 1/5] HID: hid-sensor-hub: Refactor
 sensor_hub_raw_event() for readability
To: Markus Elfring <Markus.Elfring@web.de>
Cc: linux-input@vger.kernel.org, linux-iio@vger.kernel.org, Benjamin Tissoires
	<bentiss@kernel.org>, Jiri Kosina <jikos@kernel.org>, Jonathan Cameron
	<jic23@kernel.org>, Srinivas Pandruvada
	<srinivas.pandruvada@linux.intel.com>, LKML <linux-kernel@vger.kernel.org>,
	kernel-janitors@vger.kernel.org
Message-Id: <UM21RT.43JBQ4RJLN8F1@axos-project.com>
In-Reply-To: <cf58a87a-819b-4e4b-bf80-8ebd05cc9dc9@web.de>
References: <20270101141939.61434-2-ardox@axos-project.com>
	<cf58a87a-819b-4e4b-bf80-8ebd05cc9dc9@web.de>
X-Mailer: org.gnome.Geary/46.0
X-Mailing-List: linux-input@vger.kernel.org
List-Id: <linux-input.vger.kernel.org>
List-Post: <mailto:linux-input@vger.kernel.org>
List-Help: <mailto:linux-input+help@vger.kernel.org>
List-Subscribe: <mailto:linux-input+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-input+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-input+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=windows-1251; format=flowed
Content-Transfer-Encoding: quoted-printable
x-ovh-tracer-id: 5946158886857272058
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFQM8CIof/ZVrO+4YPkfb4cDGOJkEFgR/BwfFVDYteRu5HtafooZdVx0lcsM+cXkbIQntVZDDUGOUjx9yCUyNF8+DABG2Yz4Nw/ZjdSyu4ZCruT+UtATHn6Sjuk7jVXttaNqihpy0/N1EVu4tp+yToJwaqlWPjtblK0U9recBhHkBOL2T2GfPZZTnz7qLsGEFIE4oItH6Ckdj0uX9dBKe9wSPd+szsjkt9kV8419lthPGVr48dwwxrGrihyvcluqnlkFplA1Uxob2YhHzp+XjDHAOZxkqlXWUFe0nEnRJ7L03cLjwLLhwx4AVlb9839aWFxsK9VVrVTyI9PijNNX6enEX0UpZEekx1QPYdyle5TJt7SQA0qIDGyaEJ2P7leWsO2ihIimtxXO+AT8GjClfhnUOVPrhC4OHV6b/X7mn2nZBNA6Vzhr9+OVPrwsv2e0Cc+CEZMcgcpD62J3O+YvmQ6fNmf3sa5s2RhsLcPzEofeEGGeRtPjJ/ALYO8/xDLcqzjF7plCetCCBYeOH6YK5Ta38bKKnnt8Bu5Ag+XsbXDts+pB8vOIwjKxdpzqO0RXLqkPXeDcmkjVF449/RaIaEO4JiHh4aLASAF11ysVzDro8mXShRpwFmxrRHXjWf0bvo0/LOgRxlAIt2T/xDXMXJZqQXJ/bp67+UTm5VK6OP6TQ
DKIM-Signature: a=rsa-sha256; bh=wfui4/ZvUOi4TkcjKFru0zhsb9R6s/P6xEVdrQlgb4o=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798918789; v=1;
 b=d3dD0bwSttGCkUtfXfdwcgHAcHQrVfvCcBEoE5KhSML4cD28QjBUyQ+IHkK+cxD1+FjG2raa
 6UzWqze3mvzJ9Vs+5QO6KdTKHLW34cYWL77N2QfmCUPBnpXqQWqEVESdQdTyeCgXw2XkefRGq+N
 Kzn/Fxr1CUQvRJbCllA9LfMERjDly1YLkBsr3rwlMHV9lR+WwjAjfEX8eE+eLj7C2vH6W2uWSKP
 cTToucGFQjqmVIuXn+AFXNPwO3N/UbzYT2IuTYxl7EpjFCSi+eIbzB05kuGuHaw29TI+nIz0Nff
 fz7NRa8Pozv4mXHubGzY8HUS74nt7HvJveXXyhIPsQVjA==



On Sat, 2 Jan 2027 18:16:50 +0100, Markus Elfring=20
<Markus.Elfring@web.de> wrote :
> =85
>>  +++ b/drivers/hid/hid-sensor-hub.c
>>  @@ -519,6 +519,54 @@ static int sensor_hub_reset_resume(struct=20
>> hid_device *hdev)
> =85
>>  +static void sensor_hub_store_pending_value(struct=20
>> hid_sensor_hub_device *hsdev,
>>  +					   const u8 *ptr, int sz)
>>  +{
>>  +	struct sensor_hub_pending *pending =3D &hsdev->pending;
>>  +
>>  +	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
> =85
>=20
> How do you think about to check the return value for such a macro (or=20
> function) call?
> https://elixir.bootlin.com/linux/v7.4/source/mm/util.c#L125-L142
>=20
> Regards,
> Markus

Hi Markus,

Thanks for checking.

 > +	pending->raw_data =3D kmemdup(ptr, sz, GFP_ATOMIC);
 >
 > How do you think about to check the return value for such a macro=20
(or function) call?

The return value is already checked on the very next line:

	pending->raw_size =3D pending->raw_data ? sz : 0;

This patch is just moving the existing logic out of=20
sensor_hub_raw_event()
without functional changes.

Regards,
Adrian


