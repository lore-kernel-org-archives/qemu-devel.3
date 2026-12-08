Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 609FB606A31D
	for <qemu-devel@archiver.kernel.org>; Tue,  8 Dec 2026 07:20:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=azL+OCz0;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=hxGTO2IJ
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xapTu-0003LX-50; Tue, 08 Dec 2026 02:19:26 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xapTe-0003DS-KS
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 02:19:06 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xapTZ-0008TS-CZ
 for qemu-devel@nongnu.org; Tue, 08 Dec 2026 02:19:04 -0500
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B85XbkD3117808
 for <qemu-devel@nongnu.org>; Tue, 8 Dec 2026 07:18:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 MZ2zUVw8MySBXuId8fBzKlVzki7kJhQw627iDOdjYEw=; b=azL+OCz064iBKdka
 9qtq3K5Obx5PQwLXEbqzB/gbkIZcGs5GdE7EL2G/5PqEPVe7xFe+/xG3Uz56UDOM
 sJNxHWJT8VEgeGBsekUKRk/5k3yql9GnP04keFr577lpgR775tt1hjTI0nJtLMHt
 vQVxSY/YygVUIfUN4SvMx42m6cwUiQTOSzRFG19A0ISDvOL/GgoYPaADMDdacCi9
 aHiDCPTM/OD+eRSrlDI2aiqUw0YK5+VwzndFI58TQoYCIVokWG1Usb1M22Gqqq76
 EIOsfQ2C6F1cCBaf5yii2FfgtELgXu2zUaTHcwSKHq9eIcvqaq0j2LK+uKrf3on6
 gqXmEw==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com
 [209.85.222.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdw9vv4jh-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 08 Dec 2026 07:18:58 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id
 af79cd13be357-93f2005ce21so737447885a.3
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 23:18:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796714338; x=1797319138; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=MZ2zUVw8MySBXuId8fBzKlVzki7kJhQw627iDOdjYEw=;
 b=hxGTO2IJYKzVTti3md0R9Sljl3IkR//LTstsULbgKy6k1QoIqAsPlYJr/4yHkMd9z7
 FHG7cRMPgwWh0OqMXAg9hiA4jLTlM33xYXrM5eY8jWfOkn1EA1bO50gIvqDD7/k94dQE
 CGiCSuet76L1NM2dWAkqqHaEjkuh+CF2OB0IC8ftdva/jAQf1+7rrBhOuQVROZoTIKuf
 uGnZftHgkCu+vnxiIoLzs/qngshdf4lnuM7u9bz5TQBW4TOaM6w/wnfHL+/NWYYvNb4i
 YOdUs329ulknHW1IoUyNZDfcMUm3iOj3rdaO8tp6mlbdoL8zpmrmXNgNDQr56kgEU1VA
 I0nQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796714338; x=1797319138;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=MZ2zUVw8MySBXuId8fBzKlVzki7kJhQw627iDOdjYEw=;
 b=0IeNOrs6ln8NaUiQif28VXgXZp1vvndu+tDeEH+nHcjR41JI1wh5MW55ykwRVr3J3O
 oS20wXVRzCuVA5kAh0ttK3a2towNimzb5R1YxkHfAgOgbjgoIn+rNpunUwYNp25VOLuU
 xbgsChgp4C6SAlR97OgNA7bT4dxqxJls5YAw416My+b39FJTz85JL0qF3S+fJ2ZDvjDX
 ++eyASYIrUqThw6lD84UYuIsF1aaX5RWk6NqpPcrVGfklDtbT+k5BH8D3xOkOYUqbv8H
 ZpK5sN+0X4KXt0OK0wwgyHquMbHJfjKbUeGNfr5YXlfIVawrBK1AhvwsLV1bX1rQ6sBU
 dhAg==
X-Forwarded-Encrypted: i=1;
 AL+hErEHVX3mJRBD+NsZYHMIQ+V56/p0qGWMQkgHnhXz/HhTU1L3oqOp/uINmKL98xhoET6Um9hnvEgJG8+/@nongnu.org
X-Gm-Message-State: APuU4Z/FyPu5c/dhZL+qcpthI4exA0CQ515jbX22Qlq/hIdahbozU0j6
 iRkGSWcdfNZQshl9vNs1QWRlKRTba945fnwkfnlHsTRRRhr+2psR/1FBmDkxEps8xT7xPzpadac
 v3Gkkd+2z78TUYwL0hxz/Q3YJKmsGTbeWWsLoBJ3a6Xl3zGxwPgio6j3KJg==
X-Gm-Gg: AZFdTZd65p4+faVZlm9p54VxbtXb8aQxdqM4JRZcuxxISKUX8F8TEXwTycMkCVbPXFe
 26FIMrZ7xfURSgAVLgCzMwpmkn8Qy0qtEsKQG0U45gtPBIsm7AokPyiG1z895koVAdNHCJ5xmcA
 Ti9P3kznuNNC9FoMEj6zkuTHm1E440Bs9YJWanX+8j8ctUrgJ3VxdgcbPVU8+UqbOHyScRtNytq
 sGyowSfXA2w5vVER7M3Dnli9Jp0S8LEuLOUx64gNWxEcOzeVFtuW3ok8Fl/3wiEn2TN2PTAPgOx
 urZZmKrGmdANvIjvpC/7pT+3BZEK+ruyJTgiG4lqIssm/6b5chi2geykNCPfsuuItFpKZNESnU9
 VhX6YnUzkq1LAhPkHzWQl5cMMhT5vZGnjjF4LUgpK/P0uh8EADE/tBwe6QnFFdZzvhuqbmvlcYp
 55703t9A==
X-Received: by 2002:a05:620a:4110:b0:949:7502:696 with SMTP id
 af79cd13be357-94a82e0fe75mr2092551385a.72.1796714338026; 
 Mon, 07 Dec 2026 23:18:58 -0800 (PST)
X-Received: by 2002:a05:620a:4110:b0:949:7502:696 with SMTP id
 af79cd13be357-94a82e0fe75mr2092548785a.72.1796714337537; 
 Mon, 07 Dec 2026 23:18:57 -0800 (PST)
Received: from [192.168.69.201] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bc06c01020sm45478085e9.15.2026.12.07.23.18.56
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 07 Dec 2026 23:18:56 -0800 (PST)
Message-ID: <0023996c-2427-47e0-aa76-5687e97fb1e0@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 08:18:55 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] usb-host: reset device state before updating endpoints
Content-Language: en-US
To: dongwon.kim@intel.com, qemu-devel@nongnu.org
Cc: junjie.cao@linux.dev, qemu-stable@nongnu.org
References: <20261207192319.624602-1-dongwon.kim@intel.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261207192319.624602-1-dongwon.kim@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=bd7+w+PB c=1 sm=1 tr=0 ts=6b17af62 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=p0WdMEafAAAA:8 a=QyXUC8HyAAAA:8 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8
 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfXyGiP6LSUMfNu
 eoesUBfCO4h3iMCP049QzANBewjIaK5QIYIYwe546WTM/DrfxWugH7/6biTnAoZFGpSN+LXHEWB
 uR9T1Nohgar6Yt9E7AImc9xQg0JgBXnddMkLTD/YqdbD3xTKZ/jJ1sUng8j08679Y2M6lqcT2T7
 J4AGUrfMpdcj48KOT7DnJuka+8vKmwoYIt3Cs6gCk6JreUeo9oZNrpyqraibWnUS+eR1g5BtsOn
 nh1jqI71NgcOSBWCxtIY08ChNvRxf62szlfVQymQPgy4jsshHwg1QYAuTeWhcqkA513nAUNbxgR
 EDZnsSYvD+t3ZLoXI7wuE/Ct/B1oHwk6cgs7g+fLWZK563z4S7vVp7MQLRsGQ5C1tBw7vWocARz
 pknZ1zHMVW7kHTaRcXSoY8uNDOIXcZ+8hVT/JT/6UqxYC9lm4ufMzVGhDRgRZPh4Yv6pgwteFdP
 QJPUezeiKOZuNVVM8pA==
X-Proofpoint-GUID: j5rXazhqSN63NDswB78eLaMZRJOwP8eN
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAyNSBTYWx0ZWRfX3A4UJBbYLzAP
 fTiQsuOQtPmSOSKSt8OpucviPULCD2Dk9Y5JTs6w/EdiBvEI19+wNZGhk9EgF1dC91xMfjI/5Re
 1eeWRHdG4NXMKa+T3hhVquBSGMvBgQw=
X-Proofpoint-ORIG-GUID: j5rXazhqSN63NDswB78eLaMZRJOwP8eN
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 adultscore=0 phishscore=0 lowpriorityscore=0
 impostorscore=0 bulkscore=0 spamscore=0 clxscore=1015 malwarescore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612080025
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
X-Spam-Status: No, score=-22.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 7/12/26 20:23, dongwon.kim@intel.com wrote:
> From: Dongwon Kim <dongwon.kim@intel.com>
> 
> A usb-host device can retain its alternate-setting state after a
> device is unplugged. When another device is opened on the same
> usb-host instance, endpoint parsing may then use the stale setting
> against the new device's descriptors.
> 
> Reset the device state before updating endpoints on open.

Maybe briefly explain why we choose to reset on open instead of detach?

> Share the
> reset helper with interface claiming so both paths clear the same
> state.
> 
> Cc: qemu-stable@nongnu.org

Fixes: 2b2325ff6491 ("use libusb for usb-host")

> Resolves: https://gitlab.com/qemu-project/qemu/-/issues/3189
> Suggested-by: Junjie Cao <junjie.cao@linux.dev>
> Signed-off-by: Dongwon Kim <dongwon.kim@intel.com>
> ---
>   hw/usb/host-libusb.c | 18 +++++++++++++-----
>   1 file changed, 13 insertions(+), 5 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>


