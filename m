Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CACBF606A31D
	for <qemu-devel@archiver.kernel.org>; Wed, 16 Dec 2026 18:24:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=hCuc5VIW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=emGITg2S
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdtf8-0007UY-J2; Wed, 16 Dec 2026 13:23:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtf6-0007T9-OH
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:23:37 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdtf5-00021H-6G
 for qemu-devel@nongnu.org; Wed, 16 Dec 2026 13:23:36 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BGFp6QB660724
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:23:33 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 N8/nRy/Eln1nPiWjX2+gnWcXrl/TgSMBypSHbqMfwVQ=; b=hCuc5VIWfzpQl0W2
 aQrInLLTTKZndR5T/mwN27RnLBvhUVeBK1jiyW0fm84ErAM/Cl3V9eddoR3zzzvF
 fk7HaEGmAGi/Uxx01Ubbl8pFmh1OPKIJLH9WM1mdDx7gHLWlI+tXHuuY8eZRX5Us
 H1BiyuCZDq/UdxwMDi8GkwUfyaFiHGjMX3exS+5qZo3inCxfLJgctJc6PQbHDxlJ
 LmXMJBnW4xR6pm47Ks+orO31cMxjSrMpndgLXsWIifeeAzeGHKyRaYmwwcc+rsv9
 Z62OOmH6vlFhVdrTN8lNDpLX7EgfLJm9CDX/Hg3MMp0G8yUqMQ3x2xtv672cVE/K
 Xdrftw==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com
 [74.125.82.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkhcs44eu-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 18:23:33 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id
 5a478bee46e88-386a0f79047so2678948eec.1
 for <qemu-devel@nongnu.org>; Wed, 16 Dec 2026 10:23:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797445412; x=1798050212; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=N8/nRy/Eln1nPiWjX2+gnWcXrl/TgSMBypSHbqMfwVQ=;
 b=emGITg2SeFHC8epF8f+qQqTDVFEwTojgcAEQxIAfQGHcepJKPnZQqTm9v30Pu5hQF5
 5AFZ4AVWOz5wuPOCJdiODcdX1uJx1j3CjpkRoc5wg1e8uEaqtMrEW0Tnkz9WD2sURQZx
 wAqPHMCCEidQClPQDsD+cityEZUWr994oQNrxXkWw1tBAagE575HBUQwh24gLIbG6ya3
 NZbmVfes6w/uVGmkAnMVsxTq1SmdpeVepfjeNpw7CoiNJKnPm7DlhKnTSOhGsmbMinor
 UCKew+KjkBRJLJb/5DJgCA/Hyq37l/y4NmK0wOMujOrNCTmZtwW/Cmlcf7qM+202m0ag
 REZg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797445412; x=1798050212;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=N8/nRy/Eln1nPiWjX2+gnWcXrl/TgSMBypSHbqMfwVQ=;
 b=EkmvL8zrul0q0z7lk5kP1pyFNlNi8i1vo20F1+Kyru7HhXxKHJfRD1S5AoGL8Un2I/
 AzK5zvJ2SzmP58fcWxIZ+dDUFdXPX4MGTHt3I/Hk5yvcKNUg3XcEUcocS95TdTgK2vnE
 S3A3N5FpVpjq9/X2CROXHD5DJjaIKsd68r9TdFURPlHqLBOyNDfAYBEFd9sW1152iFl/
 rqHW/1BA0iepcT60ZYar2+H60SbCK6RQ8XQW0n4q9ICDgi9AeUGtvlkiqPTu5dmQHPn3
 Y7VEfSKF1Ekd6HD94oymuVi9ooBUZuzeNfL27NHzNaOLtj7jH5DhYL9ccayY3tbCwDrX
 5vVQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHKxev8QYvJm1cohLXSMfR129uFljbyGbIUm0Gl9k6CgWZK/Am+fvFNQw1eI/c8+15TpnFgdntFZ81B@nongnu.org
X-Gm-Message-State: AB4q+uGdtDBnR6tA13wZ/kvOqWSRhCTs34sl+fA30oSBfTwT8awxRhm2
 1H5r3vOrLH9Bpv9tUNNcAfOY+YAonkF6S7zL9vOThZ36Pm0lifjHa5VHp6SW6vtUyqOthSNTPqK
 PntzjJpzK5NeUxX597rY7CdqMo5zIvXDz3zG+nNXh/Z5g5iHrIACMzV2bbA==
X-Gm-Gg: AZFdTZe06xR1zZmrqrPZdIUg+fqktvrwTJMhfyu2WP2KMINWIqw0fDUs2kdBhRzTukr
 2dyExkUm1A/kfgDsUzU+fjImRRtAvvRmQm2NgHTgsZirmYYrub9HOcqvfICpuSW5ezcirWWFtsG
 Ae82+TdwKdq6cT6D26sSPjh3GV60347t5HceoBHKEEVXeS0W9HPidYi8f2+Qn69AQAfwwPZJy6u
 AiI7WPSJJs58e+PW5aEkU4kx5ec0uaYFTj1BivEPUAsunHEpc4ZkMMTzG8egid5Kywzh07rkXG8
 5G/3taGlsbw8byEoZFKKtTR5hZ0889gO/mK7fVjg3yeZ0Tse6ea8p/oazJ3roO4sfNR6GCRE7Fg
 GAos0cvMImNtAwJf/OrebY92c+94N9dLrLkxmeSLAnA4ix1Vb6WV2lXVgvcVM9BkfHgCyQHk73k
 0pfkgLKgAPBmOX6YaqSRfRzh57D8aLCwNQxUwox0qWZJHI/ewiE3sG+A==
X-Received: by 2002:a05:7300:3084:b0:387:4f69:3c1a with SMTP id
 5a478bee46e88-38a53e31cc4mr4963028eec.1.1797445412305; 
 Wed, 16 Dec 2026 10:23:32 -0800 (PST)
X-Received: by 2002:a05:7300:3084:b0:387:4f69:3c1a with SMTP id
 5a478bee46e88-38a53e31cc4mr4962987eec.1.1797445411713; 
 Wed, 16 Dec 2026 10:23:31 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-38a41a30a7csm13091642eec.17.2026.12.16.10.23.30
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Wed, 16 Dec 2026 10:23:31 -0800 (PST)
Message-ID: <98e225b1-c723-4ebb-a584-3459a616869d@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 10:23:30 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 49/49] hw/virtio/virtio-mem: unconditionally expose
 'unplugged-inaccessible'
To: =?UTF-8?Q?Daniel_P=2E_Berrang=C3=A9?= <berrange@redhat.com>,
 qemu-devel@nongnu.org
Cc: Markus Armbruster <armbru@redhat.com>,
 Yonggang Luo <luoyonggang@gmail.com>,
 =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
References: <20261216154249.1633998-1-berrange@redhat.com>
 <20261216154249.1633998-50-berrange@redhat.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261216154249.1633998-50-berrange@redhat.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Authority-Analysis: v=2.4 cv=Y55tIReN c=1 sm=1 tr=0 ts=6b22d725 cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=pGLkceISAAAA:8 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=5JFXvlNrIrfoNxeuZVsA:9
 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10 a=PxkB5W3o20Ba91AHUih5:22
X-Proofpoint-ORIG-GUID: wMG6-GHH-rMuxtt8EgB32pFfhSQXddf0
X-Proofpoint-GUID: wMG6-GHH-rMuxtt8EgB32pFfhSQXddf0
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfXx3+QkaYHOa/1
 ao9Exhs6RMoIzmG+y4gUhp//4qSOk+A/ova5+mv5RjzH6Bpq5tTTzLgxbNuh1WonVEc9/JFNYtf
 NEeXySMCwgxrFCdo5RLY8+twdUMAZpU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA3MyBTYWx0ZWRfX1Hk2GpptxQD7
 cVLMOP1MqkKFwSe+uGGV2/GmtNEkMmKdtgd9jHs29lQ0upBvcgDj349FbKGrvIi3m0rmFOtnNoc
 2ploRc/GG98go2AKDkD38Dmcudp8Rio8HoJABYBhNXqMXrrP/6JFKZO+rmCd/Fj0dfqelU6l6Ln
 A7I/xlAJzLS2okEOq+7KuK5rXGT2WhNkGi2vJ9S+u1pHA8YO1lpb1nizipUovA7QlgTC66k5/kN
 CBhBDu7AihwJlwh+i/sw2hwHrwb5WvFdn0KO3iO6oU1rNZ+lwg7VxGHCyiN9YUSOeJEVeWvOvjF
 VFLpUlXmId9fho+zg38/jJcadKogoPa8w9g7/ghC1H2KQWHc8Ydcp4eMCCeMySmP9x7oZYEiM9V
 TXMxSYhrP7pNUPs4VHnNiW/WNFJwPgDfZJlOloQioDhhyuvFbyqDfdUyzE7qaEtgDQsD3dLMFf7
 2OTsGyALAkt7/kV4PrA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 bulkscore=0 malwarescore=0 suspectscore=0 spamscore=0
 impostorscore=0 lowpriorityscore=0 adultscore=0 clxscore=1015 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160073
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0b-0031df01.pphosted.com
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

On 12/16/2026 7:42 AM, Daniel P. Berrangé wrote:
> With the multi-target work, the goal is to move to a single
> unified QOM tree that applies universally across all targets.
> This complements the migration away from instance level
> properties to class level properties, which again aims to
> ensure a statically defined stable QOM object model for each
> class.
> 
> This requires that properties are either unconditionally
> registered in the class, with invalid options rejected
> at runtime (for example, during realize()), or that distinct
> subclasses are used for specialized use cases that need a
> distinct impl for some targets.
> 
> It is harmless to have the 'unplugged-inaccessible' property
> registered unconditionally so take the simple option.
> 
> Signed-off-by: Yonggang Luo <luoyonggang@gmail.com>
> [DB: check virtio-mem legacy support on the machine instead
>      of using 'target_i386()']
> Signed-off-by: Daniel P. Berrangé <berrange@redhat.com>
> ---
>  hw/i386/x86.c                  |  2 ++
>  hw/virtio/virtio-mem.c         | 37 +++++++++++++++-------------------
>  include/hw/virtio/virtio-mem.h |  2 ++
>  3 files changed, 20 insertions(+), 21 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

