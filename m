Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.98.184.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798919028;
	b=LIBjv5VDL/51TZPRwHun2/yuBLK4AQKVxLiNhoaf3oiGYbyOuDwOl5Nz1uo+lsPJGxJ7
	 AxmNTFQrSDSKm7cAJW80XZyEbPEntn21tttmX2QBprwgZ7gdAIXHtv8GDHTBPERq/ZxOr
	 SPeM8l6/7T2OchU66koBzIwoD1t7lPJKZIx5wYNujj/IwBWbAtfiTOIgoGpmLXdqEPLvl
	 Z5/AdVAZmYUy93XAD/xnzg8PA7HGoac9S5H/SO7Z5io/EcGUB8N0eIY5D/tPtomPJ3s52
	 8pf5FFAzyucsLMiOXogCj2NXviROxDC/hSbO1wzfk9DU/g68NRmhqXV1N4qfp8h8LeA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798919028;
	h=DMARC-Filter:Received:Received:Received:X-OVh-ClientIp:Date:From:
	 Subject:To:Cc:Message-Id:In-Reply-To:References:X-Mailer:MIME-Version:
	 Content-Type:x-ovh-tracer-id:X-VR-SPAMSTATE:X-VR-SPAMSCORE:
	 X-VR-SPAMCAUSE:DKIM-Signature;
	bh=eG32UJu0YXN0evIt4YxP3giwG8uR/yOA9FjYsD6V0tY=;
	b=HLbjehzesdB/Nf5aiJRUr0BFu3Bbpj7ifLZ3kr0sMVl0qf70dRXbTinEUICAfw97KJ96
	 0POyyGdQgyNOq5Y1ejppmRoTFO9zOV4HaHpW+gq7XPudnFomk6iGRjpxQyr3n3oZ4Q7pT
	 kJ1YQFLY0enpS/gK6yAVLFt81TYcmNoPFHmaGNswC8tlDBWEiKqrIGDxoGT3Tm74vzD6j
	 hr1TJIzuS1WciUXajBFLBxqqhg2qjBnGalaBTYrD5bkoC53Jn9EWi/EXXujrH3SxZc6rX
	 e5TaGZB43FimBDArYujDfdXqAy/YQiL2ikX1BzGek5xtQNsKaTq6xtjWqkCQr1SqPRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=axos-project.com;
	spf=pass smtp.mailfrom=axos-project.com;
	arc=none smtp.remote-ip=87.98.184.158
Received: from 11.mo561.mail-out.ovh.net (11.mo561.mail-out.ovh.net [87.98.184.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D757E606A31F
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 19:43:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D757E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=axos-project.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=axos-project.com
Received: from director5.ghost.mail-out.ovh.net (unknown [10.110.0.137])
	by mo561.mail-out.ovh.net (Postfix) with ESMTP id 4k1rhW4vmGz5vpF
	for <linux-input@vger.kernel.org>; Sat,  2 Jan 2027 19:43:39 +0000 (UTC)
Received: from ghost-submission-5ff4cb4fd7-rf6v7 (unknown [10.110.164.45])
	by director5.ghost.mail-out.ovh.net (Postfix) with ESMTPS id 4D1651001F6;
	Sat,  2 Jan 2027 19:43:39 +0000 (UTC)
Received: from axos-project.com ([37.59.142.97])
	by ghost-submission-5ff4cb4fd7-rf6v7 with ESMTPSA
	id dp2hA2tTOWsCFQgACH295Q
	(envelope-from <ardox@axos-project.com>); Sat, 02 Jan 2027 19:43:39 +0000
Authentication-Results:garm.ovh; auth=pass (GARM-97G002ff12f123-c2d2-46c0-8dee-1c71a8881ca7,
                    522AEA16A9A85BEF1BECC592E57EFC721AC52E62) smtp.auth=ardox@axos-project.com
X-OVh-ClientIp:88.188.1.141
Date: Sat, 02 Jan 2027 20:43:57 +0100
From: ardox@axos-project.com
Subject: Re: [PATCH v4 5/5] iio: light: hid-sensor-prox: Expose presence as
 IIO event with threshold controls
To: Jonathan Cameron <jic23@kernel.org>
Cc: Jiri Kosina <jikos@kernel.org>, Benjamin Tissoires <bentiss@kernel.org>,
	Srinivas Pandruvada <srinivas.pandruvada@linux.intel.com>,
	linux-input@vger.kernel.org, linux-iio@vger.kernel.org,
	linux-kernel@vger.kernel.org
Message-Id: <9T21RT.OQBTGOS1S93L1@axos-project.com>
In-Reply-To: <20270102150304.40148dc5@jic23-hlaptop>
References: <20270101141939.61434-1-ardox@axos-project.com>
	<20270101141939.61434-6-ardox@axos-project.com>
	<20270102150304.40148dc5@jic23-hlaptop>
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
Content-Type: text/plain; charset=us-ascii; format=flowed
x-ovh-tracer-id: 6010898131365063228
X-VR-SPAMSTATE: OK
X-VR-SPAMSCORE: -100
X-VR-SPAMCAUSE: dmFkZTFrILwffAMHWB/YWvX68QI/vENGVZRTqeJ8tiJ2U/wTeFZ9fQQ+y6DV/Ki+msbhBY7v/48vbXJXYdI6AE3g5Clj8EThc1M7C07rtzv2KdbmkwwxnHlAv48xOQzYCxfNIkBW/U/as7324wpY/YSqMyjKA0bOSb+SaMD0+BuK20EA3HdxoHgC/iR1ltcHiThZElkgo3ivbuEL0Pp6bo1V8p66HbUVJMBwyMLx6niv5MVmtRwGaSP12UQZAQgDVAFxu5OPs8sGb82qsX2gD3vS5+SUjD5149Uo3l9pcc2cRal8kZKzi3eJIo0zdBEpPLN0EY64aMZEMo32z1kXGLLQMdVbnvfhr3KTu5fYUSgf9DfhipZbkHDdLhk4FVuX3qHaHBzvepbRx4Zhb9MEtUImSwZ0zRFLUFJ/pRtaiZEd+c/MNDO4Xk+RJ1fQYZToxv8SpScqwgSvW8ZthS145SVE26fNEDdGpb9tQuc54lBf4UTvENqajVLaVyPlliUuG2Rdu3RLBUR/R2WstTzuCWIg2AL3uEkQ/w7UYYKiwNcvqa/INexlHa7944fG13MMhaOncknwO4AkChoH3MgglQUx9LlR9HkFDfJzwLSJtTMkz5CBwhFe9041ZfeDrkAdBzYuSRRD0KI6bj38e9VoHibYd0aiDcnjTNNuHE7Znq5+mT/ZNQ
DKIM-Signature: a=rsa-sha256; bh=eG32UJu0YXN0evIt4YxP3giwG8uR/yOA9FjYsD6V0tY=;
 c=relaxed/relaxed; d=axos-project.com; h=From; s=ovhmo-selector-1;
 t=1798919019; v=1;
 b=cGIlVp+8FCI+sHNhUcTx0HxBjWAasGrmJLI1fwh7Z2NfdRtCVerGMv+/QdDpKZgHJKJ7oDR9
 Rh12yCySVhWObFbeN4zm2Lnwtx6IeUlYjC6UqGkhkN5RTulPUYhGpRN+pyuWRY09fZeatTCkN6s
 QJJGrDjq7VXt10zxcK8GTGz3m1wnWIuCPO2zAWUC0aLEuywen+lIHzL6M5YgSiFLK+9TZkvRJ1D
 guhKlhEdU6LC159GXue9zmypT2u0D0tWJx39y2nHsCaOEbr5RivXIEX2cZKLhpWt9tuTAf4LXK/
 mh/DR/+qONhllEUYxwszQaaV7WomCFihgPf548jY6tMow==



On Sat, 2 Jan 2027 15:03:04 +0000, Jonathan Cameron <jic23@kernel.org> 
wrote:
> On Fri,  1 Jan 2027 15:19:39 +0100
> Adrian Arjoca <ardox@axos-project.com> wrote:
> 
>>  On some HID Human Presence Detection (HPD) sensors (such as the
>>  Shinetech ASUS HPD sensor), presence detection transitions depend on
>>  configuring the HID_USAGE_SENSOR_DATA_MOD_THRESHOLD_LOW feature, 
>> which
>>  firmware resets to 0 on cold boot and after system resume.
>> 
>>  Rather than hardcoding a default threshold in the kernel, expose 
>> human
>>  presence transitions as standard IIO threshold events
>>  (IIO_EV_TYPE_THRESH / IIO_EV_DIR_EITHER) on the presence channel 
>> with
>>  userspace enable and threshold value controls 
>> (read/write_event_config
>>  and read/write_event_value), validated against the device's min/max 
>> and
>>  logical bounds. Cache any userspace-configured threshold and 
>> restore it
>>  across system and runtime PM resume cycles.
> 
> In previous discussion you mentioned that it supported reporting up to
> 3 humans being present.  How does that work with just the one channel?
> 
> 

Hi Jonathan,

 > In previous discussion you mentioned that it supported reporting up 
to
 > 3 humans being present.  How does that work with just the one 
channel?

Multi-target reporting is out of scope for this series.

In the Shinetech 3277:0059 HID descriptor, the report exposes a 
top-level
summary presence field followed by three per-target logical collections
(Ordinal 1, Ordinal 2, and Ordinal 3). This series intentionally only 
wires
up the primary presence channel (top-level / Ordinal 1 fallback) and its
threshold events; Ordinal 2 and Ordinal 3 are left out for now and 
could be
added in a follow-up series.

Regards,
Adrian


