Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C700F606A31A
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 17:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=SOFyGO/J;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FgsvXjmR
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc4Ki-0003Gj-Da; Fri, 11 Dec 2026 12:23:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4Kg-0003FB-2W
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:22:58 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xc4Ke-0004n9-65
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 12:22:57 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBGuGIK787631
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:22:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 9SKnStL2OsLA6fdPVAY6HZVvceD5usloV/ts7QNun5E=; b=SOFyGO/JQQnJwyrB
 iQtHsuWDn3Zt1fMSj7S3Dt62Q76pO2DbBS1xpXU8ir6CODRP8wYPGKZzvhRvYDyi
 Tj8XD88VfgMd02bJr/SHDv8ntRYMMs/yFdmrIoF607J38puoE1qoonH8Nhnb9Ed+
 1/j6T6j1Yf79c784vaJwTlFPNEtD0vmuSrV1bSDnL/HVdCxPR9aUkfQn1vfE0VZ+
 /IDxHyz1a0ScU+u2RFde8YtRlH9Z/4vMsHXGEV7KBMqyysSGScQFtxF8oeCC8DhD
 A9OCbfZnwmIl50QSmJziS8Pr77oV8AxBOnghSKF8XjVGnq1pxG2nw6L9hmIJ8NkM
 +rx3zg==
Received: from mail-dy1-f198.google.com (mail-dy1-f198.google.com
 [74.125.82.198])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbsv2huf-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 17:22:53 +0000 (GMT)
Received: by mail-dy1-f198.google.com with SMTP id
 5a478bee46e88-341eff9e381so2146100eec.1
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 09:22:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797009773; x=1797614573; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=9SKnStL2OsLA6fdPVAY6HZVvceD5usloV/ts7QNun5E=;
 b=FgsvXjmR8Z1xEi4yJE31OCBLiagedK//ZNamjqwOJ2F7gms+yhCTQNRBcSpEK7Nk91
 +Nb8Lun/kbkgNY3L61BgVU90dRRUWOaId/MuitWRth5wKhKriiBanJvjHzKYNjZ5bW4t
 7igVhnwknUmPpKgt2u7r1rFgv8tQ/aIdxdKDrN/UNccJhHfGJW/AiNZXxLCvEal1SmBM
 x0HpEu3jIaa8k2ztPHWCwhAuF3+OtXGTCHHO1T2xGiB4z8JLJl1ufVSQxLwiBzzfQHxI
 Rbe2VN8M5LmCw8BGHXrmFDgdBXZ1XJBGMooKXFdijkTC7s0L7/9nrNHG/VJ0O59GXHxK
 bLtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797009773; x=1797614573;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=9SKnStL2OsLA6fdPVAY6HZVvceD5usloV/ts7QNun5E=;
 b=SYP+iHDHbkojLQbK+YuPotGdE1GuR7QQD1AamEtpZ7cbVacuRAOrR3uozYIsZoJ/gP
 GeTuYJ4WuLh/EHxaoBN4TNojHj6zKea/uDnZGdtBEVDNiOHEJZpN8x4F5/fFcMFrZx4I
 +tjCzWnJXxkamxHHx1FcOjUBXioOihW5qGnCWDSFLwhnJxxxkNz/4SrDG1S0mZBzdMtJ
 wc7Comn6Z4rP7TKWGl/Gkk0MAsdYZDRlFDntMzxAz3MB6XQa9bmA/nZV344oSSFU1CYG
 QpH+3DqNkMsHDZE9s1xdzoluj6fRSPBKvUgakJcJ9QRPD6tQd1wO+9YydISqc8q5+b7T
 Cb8A==
X-Forwarded-Encrypted: i=1;
 AL+hErHK/eht4bI2FsCVMjlcvGuMntGknlZb2nfx0j7U0i+sGZEMERghx7zOyro+UCXQLo7VAB1gBBXnfGRs@nongnu.org
X-Gm-Message-State: AB4q+uEhhiZNoUQYywE4/ecD5fM8yyf7vpYMi/EXXKx/c/Wsb13xGtk/
 1/sq9X43d4shggjw0uyIoz38tSRgTMCG16kgrop6OjgIAzokdaTLWp8K9PhY+LIntjHmWHXE/B3
 Gb+15SmHVqnTGceJZgWJFcUf3KF2ilEWYX/fTwMj0b3nATBRLaJeruv2H+g==
X-Gm-Gg: AZFdTZe0ztkAFeMIvUXS0I7OWY/POA8PC/Hg14TwAMAo9GdxmKpLNIiv7e8yIr/Vf7G
 9zPDEtC92JadP0OqAN66sXwWg/YAHDKqceoGhBmcXn35Ul9xCWjL6iBB1ogSeKsmgkrSALOpFBW
 LE5UwRBNm7bTTfPMoYxZmGq1i4R3sbQ4qHx6jhveb47GOPcTmR1paaHlYFUFJGFiyW5vZJkSQDv
 Zg33JC6wJvDwa5Xtwpx3VsAzUtl7IMU+etOzur9whRufib3TwjN9TaIiBVFhfrE8reXspwTGJmB
 fuEV8ZpsS8WT6mWtK/babjrvpFSoJAKPiQt/a0YDYxSJP4o+d80WaiXvBCSqAUAgYURNO6PK8fp
 Zj4nUSHKJ7DlL6W4JRJTwRkh7MKCFhI1DNBjGGhGCzrR4WjxuVxoEmbJp2tUSv9ggzzH4f4Ino5
 P1qtir0mREfkWWIrMJOwC47kHOLfArvvqOpmonwgogPAE=
X-Received: by 2002:a05:7300:8191:b0:386:a9d3:6ce8 with SMTP id
 5a478bee46e88-389e35db554mr3169448eec.7.1797009773274; 
 Fri, 11 Dec 2026 09:22:53 -0800 (PST)
X-Received: by 2002:a05:7300:8191:b0:386:a9d3:6ce8 with SMTP id
 5a478bee46e88-389e35db554mr3169408eec.7.1797009772371; 
 Fri, 11 Dec 2026 09:22:52 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389e77968e2sm7864193eec.16.2026.12.11.09.22.49
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 09:22:50 -0800 (PST)
Message-ID: <9c320f6b-d3fa-4259-925b-d5e233794368@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 09:22:49 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 02/48] qom: define a TargetSpecific interface
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Yonggang Luo <luoyonggang@gmail.com>,
 Markus Armbruster <armbru@redhat.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261211124026.1712681-1-berrange@redhat.com>
 <20261211124026.1712681-3-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261211124026.1712681-3-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-GUID: TeiSpwSxSXNQzkitZanOlGVH1Z-6gzN9
X-Authority-Analysis: v=2.4 cv=EttHPicA c=1 sm=1 tr=0 ts=6b1c316d cx=c_pps
 a=wEP8DlPgTf/vqF+yE6f9lg==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=qyzykTwO31cudFK5PCUA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=bBxd6f-gb0O0v-kibOvt:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfXwHhLJgLLpyph
 j1/3jaxcfxctmYbZgcGD51rgfBudhbWQbPwzAaZYiK0XeuxrKZD2xuXsLUbqG+ZlVrK+gR35ch8
 cw5dyKlhNqemeI7ETiG57K6IkcK4fJCVAWYrnvlhJYLCJEF5cYIA0WpD8G5gcV3ivAhLPeEU/E7
 SOf5n4+d/4xdPtw0UCpjg8OPZk507EM9IZab2kCC2iRwq+HZAmWl6YVhNHCqvNzEBgGxrHV3MRZ
 syAAm/COn/F5LSg0wNbxKHzf9urd1iiZMuoT/yZudag9KHdPT+K/cY4pp1rFHOMZjaQ3vmDaMzH
 IS7zGTXhzOKhZrVyZZp/GYOvxMbKbcq7h85hSs1RURTAznXWmyTtJQZQmEw1LItyHPjl6CjJsjr
 528xJVr2e6znmaRXSzychX89d5at0A2McYDceVJ+sXiSr1PZMsOZg1LvrOrIXG1IU7SIbwBx4xi
 dPichbwdICUJUpfHqcw==
X-Proofpoint-ORIG-GUID: TeiSpwSxSXNQzkitZanOlGVH1Z-6gzN9
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA2OSBTYWx0ZWRfX1HtxoDSn2Rhl
 O5HoNiiAKxO7HploL412XEaG24bkvMRaQ4Y7VABR6jUdT/Pj7A6S8oCqPsgT6v9u9K4ywmr7U0d
 Zt/O7rLKpMt/ii41UgpbxRQJCwf4baQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 phishscore=0 adultscore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 priorityscore=1501
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612110069
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/11/2026 4:39 AM, Daniel P. Berrangé wrote:
> This can be used to declare a type as being target specific.
> 
> Implementing the interface just records the target metadata,
> applying the enforcement requires the object creation path to
> call 'target_specific_class_check()' to validate the system
> state.
> 
> This approach is intended to allow classes to be unconditionally
> registered, which allows introspection at any time. The target
> specific enforcement is applied at runtime in the object
> creation codepaths that need to apply restrictions. This implies
> that QOM class names must be globally unique across all targets
> known to QEMU.
> 
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  include/qom/object_interfaces.h | 75 +++++++++++++++++++++++++++++++++
>  qom/object_interfaces.c         | 31 ++++++++++++++
>  2 files changed, 106 insertions(+)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

