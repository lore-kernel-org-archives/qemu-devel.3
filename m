Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8141606A329
	for <qemu-devel@archiver.kernel.org>; Mon, 14 Dec 2026 16:27:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=c5fz9Rjj;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Qb2t+UKc
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xd8tM-00027W-5m; Mon, 14 Dec 2026 11:27:12 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd8tB-00025I-8S
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:27:01 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xd8t9-0006jj-B5
 for qemu-devel@nongnu.org; Mon, 14 Dec 2026 11:27:00 -0500
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BEGAw1j1464903
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:26:56 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 ERps15bMg9KlM219tkDUaMV58UdYh7PEZzsLueMl+KI=; b=c5fz9RjjgHGUhKpY
 d7lE3zhgUmjQxyvFY/xR+/m054gs93sX/Gh56REcOOhdPhqfqQFDyseYd4+lYNJR
 uTsxjm8eqqxAWReTaT7nN7Tfm8SwuTcVVtcg6K3PCbR8ZQ5+TzZO7lNhJyxpmd8g
 1fsJP2cylrf0d799c5HvukI4mwBVIbBKisGCGqrIVI9bEfF9sgIvyGjWDvF7xlMa
 SS4ofGvxeBIO7hFQiIKWew/O3RBfZPLzUiax3zBdcBxXnnvyyKsjqmXzV/vHbvFt
 YtdnSSGHORukoNpG/YpZ6vuD0RjBaRVBw41ema05l0e9a7epsHM2kKEoCFRPXo2X
 w0cUhA==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com
 [209.85.222.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjcxphurf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 16:26:56 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id
 a1e0cc1a2514c-99e0ee0db35so3019959241.2
 for <qemu-devel@nongnu.org>; Mon, 14 Dec 2026 08:26:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797265616; x=1797870416; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=ERps15bMg9KlM219tkDUaMV58UdYh7PEZzsLueMl+KI=;
 b=Qb2t+UKcZOcX+q8AHjd8r4+z0Uai8fk2MKoAsXLrQUzPqpeA6rD9xDtF1gbcHzzJAa
 CtPkwqxILHtrRxII9RMQmeg6Uvm5ACkwWhQkxR+4W7CTUey/q5pfQ5lggAyt/MtkEJOX
 3cfVebkopLyoxhSQANo0vkeEaNfHK5ygtgKZQXjbe1FzdqR4g/1ZYiJHNd/69ysqJYxQ
 F08n0zdd+Qnv7PyycZt43jU3wC0hsn+5AAsTjSOGqZwMdROF0MHb0GpcnMBJCdcmILjg
 Yobl21I9d5DSUAk2w1zZUE496vY+P71AeLAtUDMLFst0Fgq9nqifEOGnnjnZtuz/R7eQ
 REkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797265616; x=1797870416;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=ERps15bMg9KlM219tkDUaMV58UdYh7PEZzsLueMl+KI=;
 b=fq59/jaMV4BRUrm3oL1IhYnPVDRdZd5JVzjwU5lF99U/CmYyWkZgDQ5AxUQr+PmET2
 hp6pUTBSd9Y8wdbHLyJAMr3Bj16JrirmJH9S3Y7xVDGmYJBoFMtpUgGg7K1BdLoDr2LP
 m6RgnRc4+E7VFS2Dx/xQOSD+C7gtsvhAqm7YNmkLS0pjfQ9NY8pF0PObufvb71l6LVZH
 jNygfc+BVtD1PrbUOxesIwCdiGKhAdCI+XT9usw2OG/FoHN0BOXkLomLBBULwPwufI7p
 Z1RxpxretB405Z5rXE8X6gDAammTvHNKqscT8Wgx5dW/ekSQX55nowdpJJnDDM7EnSiV
 aTzg==
X-Forwarded-Encrypted: i=1;
 AL+hErEnHqiJwMVGz4YKSi0/x3gey5pTZMZH8fqxavPu4buDoi1DK70dJ3QRiwBC6YS2h+C3pfmU5x5Vzeng@nongnu.org
X-Gm-Message-State: AB4q+uEfhGKpEn1zLSCVbX1boYZGPX8iJoM7J/Xby5Terb4x9LE4m1ed
 R7MlG3YeINocYjiIFwOU69Wzamzo+EBWkXl0A+IUwCR3rJXu0PwDNHAGexqGvDPWKIaOCEOXs4g
 bW3Q9KfvBUMl4CQkI2LTimr7KsLu6SxX6j/XCltMdS86Vfqsks/RwJOMIZA==
X-Gm-Gg: AZFdTZdgVgImcKuMbybql9w+w0EziUvy2WQfHA+zqvk2keDGVqO+zVwwm43kUkCkJxB
 kZX6s+me6ylnDJ7XWZfuRIB54pNTc5DWL3wSAjbS57vCseY7GMFLSPCCT0vOoOMmE95Ac2BrpGX
 Sz+YHEUXafPCRxK07swXrclGedWXHqGd9DJWzOP+j1yn9FBYfgpahRbPPoCK3WZJ7Fn+V+U97kC
 7u78LIHv6UBBX4OAC5sUkJeHnHaOCFDovowsc7w5+o7GjA6AUp0Pbyj64xxWw0NmXuhyLjaKSZ/
 91TiJRxdo8yD9pD4HGKQAPH3dAV5QBKGpau72o886qM1Fa/f/cT/wh3hsldC/Vg/hf09JPyqVlW
 cLyGJOE20GgNvwziSfcsl5kfGGwTvLOXgkEwTD/5LmUvvh7kNR18G6eZZ6ZdcngKcNJ9T5tfFHB
 PLuaQjAxA9c2jOOqo+og==
X-Received: by 2002:a05:6102:e07:b0:7db:278e:4fbd with SMTP id
 ada2fe7eead31-7db88b23535mr4587958137.5.1797265615794; 
 Mon, 14 Dec 2026 08:26:55 -0800 (PST)
X-Received: by 2002:a05:6102:e07:b0:7db:278e:4fbd with SMTP id
 ada2fe7eead31-7db88b23535mr4587933137.5.1797265615236; 
 Mon, 14 Dec 2026 08:26:55 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4e64d2616casm11169090f8f.50.2026.12.14.08.26.54
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 14 Dec 2026 08:26:54 -0800 (PST)
Message-ID: <de16c399-54d9-42bc-aafe-7dd34207b7cd@oss.qualcomm.com>
Date: Mon, 14 Dec 2026 17:26:53 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [Qemu-devel] [PATCH v8 5/8] irq: Add a new irq device that allows
 the ORing of lines
Content-Language: en-US
To: Alistair Francis <alistair23@gmail.com>, qemu-devel@nongnu.org,
 peter.maydell@linaro.org
Cc: konstanty@ieee.org
References: <cover.1474742262.git.alistair@alistair23.me>
 <52e5d361e3b5a0ea8554aca73ee65ae2b586112e.1474742262.git.alistair@alistair23.me>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <52e5d361e3b5a0ea8554aca73ee65ae2b586112e.1474742262.git.alistair@alistair23.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfX8t7jrT93u02x
 sSy2SIC0+FoJ3scSQekz8B/BehC8/94b+4hkMH6UxqKIcOOZpZWWC6dam+dNfNiSNZyCt7fd6cj
 T2PHdY5n1srVcNkfvAzqQ8vZUDcC+Ok41It8TUkdEjUbXPAKrnplBibVT67v9l1WXY1l5shtI15
 DSNVKDhor6OAh6os9k42fnzPveLLhPHL00qEbqAJLZjJLpqwFY9i9tKVOYeuDV98A99XmGT2TCU
 OcPbR7RAh4uyFFQ5pO8aE0Wr6Ukr025qnEZ0WYQkCjkrCngjzbROwCAtP0A5KUKn+9JehlwwCB5
 GEIG32oIc7jLWHEQW0uQonqQvCncPZJ10O7MrhIpJ0GBERE0l6Z62MjDinDTVByBuMuutWBAk0v
 MnzBVDpruSYzcxegjn4MNF8NMi+aniEK47TGNkiGRdiK3q8cLEzCLq1528F5yshHzeTPTN09gyd
 uR7zN0uv2rTC3ccGFuw==
X-Authority-Analysis: v=2.4 cv=Iv2L47/g c=1 sm=1 tr=0 ts=6b2018d0 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=_s8HrWqbKh7qjjL3-6IA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-ORIG-GUID: h4aeZ9iZvVX3Lm8f4GFpmboaH127FarT
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE0MDA2NSBTYWx0ZWRfXykhAZPAyFSsI
 T/DOijtRQYfnz7sX9QdlOnfcpANaCz5uaYmh88pf5b1Qcf9PNBEKilfEXGr8V1sTaOMhWyX8wZA
 qrabx+KofYXiEsw/0R2ulyXnx4UA7Sc=
X-Proofpoint-GUID: h4aeZ9iZvVX3Lm8f4GFpmboaH127FarT
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 lowpriorityscore=0 priorityscore=1501 bulkscore=0 phishscore=0
 suspectscore=0 impostorscore=0 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612140065
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: qemu-devel@nongnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: qemu development <qemu-devel.nongnu.org>
List-Archive: <https://lists.nongnu.org/archive/html/qemu-devel>
List-Post: <mailto:qemu-devel@nongnu.org>
List-Help: <mailto:qemu-devel-request@nongnu.org?subject=help>
List-Subscribe: <https://lists.nongnu.org/mailman/listinfo/qemu-devel>,
 <mailto:qemu-devel-request@nongnu.org?subject=subscribe>
Sender: qemu-devel-bounces+qemu-devel=archiver.kernel.org@nongnu.org
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Peter, Alistair,

(committed as 1b2556776531ba3f492f5ce9f6ae769f3b4e7a82)

On 24/9/16 21:20, Alistair Francis wrote:
> Signed-off-by: Alistair Francis <alistair@alistair23.me>
> ---


> +static void or_irq_reset(DeviceState *dev)
> +{
> +    qemu_or_irq *s = OR_IRQ(dev);
> +    int i;
> +
> +    for (i = 0; i < MAX_OR_LINES; i++) {
> +        s->levels[i] = false;
> +    }
 > +}

AFAICT this is dead code because nobody calls it expressly
(being QDev, not Sysbus based).

Does OR-IRQ require some reset? If so, %false doesn't look
appropriate for all boards, do we need to expose default
reset properties for each line so a board could set in what
a wire is reset? Do we want a tri-state with floating option?
Or can we simply ignore and remove?

> +static void or_irq_class_init(ObjectClass *klass, void *data)
> +{
> +    DeviceClass *dc = DEVICE_CLASS(klass);
> +
> +    dc->reset = or_irq_reset;
> +    dc->props = or_irq_properties;
> +    dc->realize = or_irq_realize;
> +    dc->vmsd = &vmstate_or_irq;
> +}
> +
> +static const TypeInfo or_irq_type_info = {
> +   .name = TYPE_OR_IRQ,
> +   .parent = TYPE_DEVICE,

                      ^^^^^^

> +   .instance_size = sizeof(qemu_or_irq),
> +   .instance_init = or_irq_init,
> +   .class_init = or_irq_class_init,
> +};


