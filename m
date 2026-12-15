Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02789606A31D
	for <qemu-devel@archiver.kernel.org>; Tue, 15 Dec 2026 22:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=JIGuh10a;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DAujv8BO
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xdaur-0001D6-3b; Tue, 15 Dec 2026 17:22:37 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdaol-0005GK-PF
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:16:19 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pierrick.bouvier@oss.qualcomm.com>)
 id 1xdaok-0005IE-6P
 for qemu-devel@nongnu.org; Tue, 15 Dec 2026 17:16:19 -0500
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BFLH8Ag109420
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:16:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 jsN1jIsXgMuTxI5ts8a3fN9j0KabfvfzNzdhqkkjhiQ=; b=JIGuh10aPwOdFUqj
 GGldp25fIXnUqsn7eOla0gYrltIPZLdeRLP7vefSDgzgkZF79xnROqyyfWsb2ppT
 N+JoIdhYpvCMQuz6TO8Dcv/Xx4QvTEs6Yn17sxcgC7ej8MgfUEXxnpO5dhyiJt8M
 7vQCjheizESBlvpmFas0WYuR8Nn92TP6CpVsS62yQuBITQ0xtMx8okxAkSjuSsIp
 DIguleMLSva9RcWU5kiAHR/BRnKXgV/GmDLrDliX2VmcRuVvUWQFiyDpnbImC2fr
 WZ/D+W0RjpTGYZbtf6ITEU91kjZmOFxbvRLy7HEIdiMFBZU44b385qUGtJAYfvUi
 cdbqjw==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com
 [209.85.216.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e3m17-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 22:16:11 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id
 98e67ed59e1d1-3b8b92e8480so1625114a91.0
 for <qemu-devel@nongnu.org>; Tue, 15 Dec 2026 14:16:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797372971; x=1797977771; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=jsN1jIsXgMuTxI5ts8a3fN9j0KabfvfzNzdhqkkjhiQ=;
 b=DAujv8BO0CMHBswmMsTCDvimdjRdQDg2c7T0rH7Cs9iYD/3S22MSlLoomHZ45fAupg
 07V1LWuR29goIhnC96gqMdreuEFwL+yVN9gl15aOX5qKNHI7bjmpWZnSY4FTwbBlTou6
 NJBFR9G14lRNDdUANTnV6mWR8jameWIwggW4pXg46DE70IHCUHPuUkKulBk2fazeCMI/
 bu6ic8Ur3cUQqojbQGcIMSTCWd23DDaX46q+Fv+A3WryIP5qwAK0EugO7oVfsBgLmVS0
 LbmWhgkfg0SsFXSHZSMeiZlHZOc0XsnDn6aS6aSSb+TIIqVSn+MCnup0buDT83+QKI1A
 z8sA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797372971; x=1797977771;
 h=content-transfer-encoding:content-type:in-reply-to:content-language
 :from:references:cc:to:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=jsN1jIsXgMuTxI5ts8a3fN9j0KabfvfzNzdhqkkjhiQ=;
 b=lrmGRWgunK6ptzpeZ0Ni++wzeRj+GGDrCdAFLkuGASZbNcih4bTVQj4CDtnAvHl+ZK
 jR4wLFcC1TILTPlugWV89WhnQwyjhInfJ+EKHLnD5FYt8jHlSe3R20VTx1smuGcSEOUq
 6sqlM7W91S52piTfGOUbPq+h7zXRT6dVJoNqHdRJLitM9eD3IK5Nicv1KLCUoCZnAD8Q
 X8Zm8g0AFJsB2ag3ekwdGR+E/iBSh7CERJO4O8YtxEdAaVJqCtavm04HxbeLdJ6o7sHu
 6T8W1JAg2Wbvm4ItrZv3ca/FlYbsLjCD6pYyv4Wmi1SXbac6R6M4q8IU75kv+3xbFBRl
 zvaA==
X-Forwarded-Encrypted: i=1;
 AL+hErFhJMLvTkzpADYy/Jynvo1VwhMdCp0DwhkH39/bUf+FEYTZhQCAKaIo/k9ZZs7Vf2cdypjrvDh78/4o@nongnu.org
X-Gm-Message-State: AB4q+uF2g3Mhwwo6M0qdvdemKKTe9VsaZbQLD4SX6oiylsVPeF67dKG/
 B7MNk/iRy1QcojFTsR6jIQO4hAB3bYwvUCMEzYVFjUjk3sbQrf227kYv0bztALgOBXd5EmPITEY
 Oa9xkty9pjznnCFykILUboSDAeTyaSweF0lVIDtT7bS1ZWMLvYxovU4vXAg==
X-Gm-Gg: AZFdTZddBhN5TXmEnTdy6vIkBgmAM1lKkVMlOgXcBv0g8mPevniRPR3H9LRgK5RbKSD
 RFTFRZL/ifK4DD+4/ZfdPTMpNNtYy1W8tQDgYf5rig9/qwnp6l+Z1DrzcOqg+k+emgAtJFyoCMz
 zoouFOVaHuhgalc/ABK0iKgJUYDlNPgnxrHKay0ydMpCUHBSK+2ZJSFpWnVU+Uf28IyEEfvxCge
 D/D8a84EfiYvTaobNfZLFkQzYRp7JlrrJCp0f96zE6SQ7gGY8rUQZBf7uZntCjq/Yqd6i7IJUXr
 EDu3oicWJ7+7BKMp/jrNQDN02wogZUFV7Tx97JeJ6H14o/pNMClr/w0iK/vemRZZ3Use3eXBoJF
 uR37J4lvqznA+jqpt0Jw6laSm4bNy3dKVJUaiLIJ0K4jEiE+mgpCBoTXilOwRDwXCNmWHtPZNUT
 g6nFisTBEp1E9iYixvJQwnojv0jIw0y23VSnjy5sGeKKI=
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id
 98e67ed59e1d1-3b9460723b1mr739411a91.39.1797372971254; 
 Tue, 15 Dec 2026 14:16:11 -0800 (PST)
X-Received: by 2002:a17:90b:51c1:b0:3b1:21d9:4c3d with SMTP id
 98e67ed59e1d1-3b9460723b1mr739393a91.39.1797372970731; 
 Tue, 15 Dec 2026 14:16:10 -0800 (PST)
Received: from [192.168.1.199] (192-80-163-190.dyn.novuscom.net.
 [192.80.163.190]) by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3b9351edd6csm6147995a91.10.2026.12.15.14.16.10
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Tue, 15 Dec 2026 14:16:10 -0800 (PST)
Message-ID: <e29d0831-c67d-4a9f-9abc-0959b8f052c1@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 14:16:09 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH-for-12.0 v2] target/hexagon: make SSR.CFI writable from v83
To: Brian Cain <brian.cain@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org, Michael Lund <mlund@qti.qualcomm.com>
References: <20261215043428.3905386-1-brian.cain@oss.qualcomm.com>
From: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
In-Reply-To: <20261215043428.3905386-1-brian.cain@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX2A4TWJeJ+ePl
 zXRMgLfz2W5u5phzmj28/ZO8yqlYqMkQq1yCAdcUXvZCZqM4/1cN+dJwD3+fI247cT5HJFAVVOO
 CHO8aGerhgoq+LZFAeQwE0TjpRTwsss=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21bc2c cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=9852oil1ID9t5xBSyQ/BEA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=69wJf7TsAAAA:8 a=EUspDBNiAAAA:8 a=fHvrEMKGglb9i2IiB6EA:9 a=QEXdDO2ut3YA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22 a=Fg1AiH1G6rFz08G2ETeA:22
X-Proofpoint-ORIG-GUID: gRFSVVtxPMH6pU3SCA4EGIMYyHKT_eQB
X-Proofpoint-GUID: gRFSVVtxPMH6pU3SCA4EGIMYyHKT_eQB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA4OCBTYWx0ZWRfX8BpLvu8THoyn
 1xlXz+uGpz82PwrBtEWv8ZZJTf9uo5em0W0KU70UZ+YLKuaq8MCZ7Jf8yhsiAmJ8tvEFC2unMxA
 yWFXGZx+UDt8eAW5l9YHrv585MUwoBbdBQeTEaTYPO90Sqfoq3MlHw9YFIOUG0nndbxXckdhR1P
 ga6tY3VIuS66z8h8nMMvoglJT6Oye1yFXkfBVgK7gW/6ZDs5GSlq8PCVURfovYrcks+5X6ln+aY
 KpdqLzAW+E1ZrMAJRX29fh47upOVD1C2Z2qJ9K4BHxr5Yp1Z8G3QXx0HRy7SFLsObYwBaLDlTja
 SDB1LcOSiACkdlYSp9EUYzxIQaPfOqzqvlHrgsheE5pc4eXPZ/Sv+QAe1YbOz0G8UCwZDgPx15X
 TJfwqpSzQ1VkpgZlY0XgYd3SQwt3Q40X2gJsBhm4yi9PAgTWuAyf9Wp5rwiPD6DSBoz9A//dbav
 4tBXDpDFe4T6OaWQm+g==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150088
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=pierrick.bouvier@oss.qualcomm.com;
 helo=mx0a-0031df01.pphosted.com
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=unavailable autolearn_force=no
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

On 12/14/2026 8:34 PM, Brian Cain wrote:
> SSR.CFI is a read/write bit starting with v83, but the SSR write mask was
> set to immutable.
> 
> When a guest OS restored the SSR of an incoming thread with CFI bit cleared,
> the write was dropped and the stale CFI=1 of the interrupted thread was kept.
> A later rte then restored that state and raised a spurious CFI exception.
> 
> Allow guest writes to SSR.CFI for v83 and later.  Also make rte take
> the CFI state from the SSR value written by the same packet.
> 
> Fixes: e35867b9ca57 ("target/hexagon: implement control flow integrity (CFI)")
> Cc: qemu-stable@nongnu.org
> Suggested-by: Michael Lund <mlund@qti.qualcomm.com>
> Signed-off-by: Brian Cain <brian.cain@oss.qualcomm.com>
> ---
>  target/hexagon/gen_tcg_sys.h | 7 +++++--
>  target/hexagon/genptr.c      | 3 +++
>  2 files changed, 8 insertions(+), 2 deletions(-)
> 

Reviewed-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>

