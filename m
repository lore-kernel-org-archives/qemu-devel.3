Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F54606A327
	for <qemu-devel@archiver.kernel.org>; Mon, 30 Nov 2026 15:54:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nsZQb/zF;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UOSywyuK
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xY3hW-0003fW-8v; Mon, 30 Nov 2026 10:53:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hP-0003ZW-3b
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:51 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xY3hN-0002aA-I4
 for qemu-devel@nongnu.org; Mon, 30 Nov 2026 10:53:50 -0500
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6AUFjthZ3449336
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:53:48 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 07kW58DbkbrhZLbawXJkI0FE3dzBldQiFkBTLaCbwiI=; b=nsZQb/zF4TIscjqr
 EOoooNTXBeAFm+ijVHMWqBOpkv3h5eEKYucVDTwhQTHYj9DPvLKG/08uFR+giR74
 YOtiYW3od+xAvtZn1tpKSgHtW92eKuEEU5zqLPSziWzFgYlpzWTdKKQhYbgNIc8B
 azl2JJLOMzpjcrepESgjKulpDWR53IhJnkqiaspO6cyen0DZ1tXydeO+p8K1n1mo
 umDkUfOU3xJVuIIt9b7N4a88uIjGss7RsTCCNNVSUU5DfrXukRCyUqze+blmnTlW
 Cq/cs8Slpyk8jqM4KNZLdeZ+pwiZdbMLsfscZd1V4Evwc+s0RYt0ion7ev8KoAqH
 T5vfpw==
Received: from mail-yw1-f200.google.com (mail-yw1-f200.google.com
 [209.85.128.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4j98ud8wk6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 15:53:47 +0000 (GMT)
Received: by mail-yw1-f200.google.com with SMTP id
 00721157ae682-8b3b74c495dso158440067b3.0
 for <qemu-devel@nongnu.org>; Mon, 30 Nov 2026 07:53:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796054027; x=1796658827; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=07kW58DbkbrhZLbawXJkI0FE3dzBldQiFkBTLaCbwiI=;
 b=UOSywyuKHmF6E2oAKTUpLRxvX2YYX/14erwHGAnL617Yi5RkL0/1UjAJu12e/pSoGI
 qSDfX5OJPkqUmjRSNkyai20A2sr2ez/FJKrk/wSPZMdL+gPdKqo0fRNhzI1/GmNhmfbi
 h2Uvubmo36RJC2DtmPzQ8bexO5fGTfABIsHgAzmKSdBZKVdjaGoGeKraJYvTSPwSvo4p
 bXrAyoIj7K/mi6SJqaNuFwmOFQAzcMNiBcdP+lH1FubvwtdT4KOXTdrslrbxaBhVMxa/
 t2/B4vNwKHrIsuVwWNtjww6b7LDNJxE8fzLILFXecA+3ocBVmkV2CVVs1LP3uwiWTaMt
 ZWkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796054027; x=1796658827;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :cc:to:content-language:subject:user-agent:mime-version:date
 :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=07kW58DbkbrhZLbawXJkI0FE3dzBldQiFkBTLaCbwiI=;
 b=S9K9ftBUk8JCD0CuGfqocetMi7PTRt2pBNjA01i6s7nhkVt7OZlCvBor56y2HrJfN2
 FM8Jo8hVTniuTYDBpP7t9hwwdYkXZU07J5J8TkMqa2TVxjd17z7/HDe/0SvLWRiiMBMl
 XOOaJwGXDGqI9Gqpo91b3PHzU9uyW9rWwjKMRRnhjbov04HabvJmvwG0B9AN6xdOOI5X
 maOSjfsKcp+Sd/9WV4tNNCXqah2/bizRm9dP+d6noZ+BpT7OutQXwY0gMDBQW6nEwg3p
 P8t901yr/Fh25y0SdLFYIaJOkLsshVOAWlledNklzyGEZMpgUu2IzEHeJLH/P2MuyzJJ
 ODvA==
X-Forwarded-Encrypted: i=1;
 AL+hErE20nRzTzvf+U7C4LJECBp/FWBTODmJKDA7ZB8QQHmQQ218C2FgxSVJQdA/aGdwYOeCffCN2p8fwxnr@nongnu.org
X-Gm-Message-State: APuU4Z9fQZLDLBT4MnEte3dlDUDHVV4LrNwcxO/lT3sooDEaVYtIlhXn
 bZDQqLiuFsaJ0G2munWPfLWZbcdWcrKSn+DGscWww4Jow/4vxluxOIGD8MDZmX7OrOoMPjLYnBB
 svcqid4MkuXXdo7EUXXpMVQF0qrv/NtOEkxsyftpGaW7AB2+PLDseOf9ZAg==
X-Gm-Gg: AZFdTZeYASpRDKngDWzBFSczo86QZcHXBBmx1uSeq6VTgqTAmVhBLbHbxFSrNmcmWVE
 dFmcMZmzp7ZCkfgCDQUYnO511zvVFLZ9VFKez5B/M7nAPxe1C/4D7gcDZlamFYnF/IkngvpecZ4
 MgqXHHhg3o2465pNB8oKP6SAW/JhUZxk3TlQ77mxvbmPm3NhEB1vJXkOLVLF6gfbqcWGBEdNoBg
 8nGn58Cjy6vfrkpScUO8in0IuOyNUI+wCMKDCIxvnRigPs83wQmmXie9VUjpV6ntn/7RdJSLKzI
 BKY44vEZhdbR1dP4OsLA1N0Joa0owv4amahzoQgJAgUEBxuhT6nYP4KtNm9MQ1VMa+KzI1PQykO
 A1BC3qhkRxFw8yg/k2BvVM0Jd6MfYossPMAwtwMkGbIghsCDL0BZKDF6SfVwV++aAg4YCVb+Tbt
 X/X2Uk2KRfZ0SGSktFOG+ZYI4c4hozl5Q=
X-Received: by 2002:a05:690c:4d83:b0:8b4:e17f:f801 with SMTP id
 00721157ae682-8b52031b61bmr126005337b3.9.1796054026935; 
 Mon, 30 Nov 2026 07:53:46 -0800 (PST)
X-Received: by 2002:a05:690c:4d83:b0:8b4:e17f:f801 with SMTP id
 00721157ae682-8b52031b61bmr126005167b3.9.1796054026559; 
 Mon, 30 Nov 2026 07:53:46 -0800 (PST)
Received: from [192.168.1.14] (alyon-655-1-564-32.w80-9.abo.wanadoo.fr.
 [80.9.105.32]) by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab6b110d56sm65581610f8f.40.2026.11.30.07.53.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Mon, 30 Nov 2026 07:53:45 -0800 (PST)
Message-ID: <3b89b198-ce62-4a58-8a82-6390380519af@oss.qualcomm.com>
Date: Mon, 30 Nov 2026 16:53:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] hw/virtio: Remove hw_compat_4_1[] array and
 "x-pcie-flr-init" from virtio-pci
Content-Language: en-US
To: Thomas Huth <thuth@redhat.com>, Paolo Bonzini <pbonzini@redhat.com>,
 qemu-devel@nongnu.org
Cc: "Michael S. Tsirkin" <mst@redhat.com>,
 Richard Henderson <richard.henderson@linaro.org>,
 Zhao Liu <zhao1.liu@intel.com>
References: <20261127144059.278754-1-thuth@redhat.com>
 <20261127144059.278754-3-thuth@redhat.com>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261127144059.278754-3-thuth@redhat.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX9u9L3ccauf76
 xDjGQezGlYFY6K7AyP/mzKfSc+oRPpcMpjoxaBnFA6pFoZLwuCYdEMXJ8VRl/E1QJPZq2IAW82K
 7pBjPA0xNP8VsQOu8CgNuq1KT4K8MIk=
X-Authority-Analysis: v=2.4 cv=edqo7LEH c=1 sm=1 tr=0 ts=6b0d9c0c cx=c_pps
 a=NMvoxGxYzVyQPkMeJjVPKg==:117 a=lZDquRDjqjh+6htrSBzAZQ==:17
 a=IkcTkHD0fZMA:10 a=zJRp6_cAMcgA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22
 a=20KFwNOVAAAA:8 a=EUspDBNiAAAA:8 a=khG5fvCpM-qQ9-gI0AsA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=kLokIza1BN8a-hAJ3hfR:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMTMwMDA2MyBTYWx0ZWRfX6v68sxMNskOJ
 NwVdoHVdwFC7QuB+32dZnlDr14ZfEIU70ftehCp6OJfW75kXWWYdGby/xP9j6vCz0H16oZmPZE3
 5bKp/wPK9AG1S345YyaKgZ4lnIWKul+gSx8K2t5mODVn7VohfT5PZgDA6MlRiwcb/V/p7HFuSc9
 ZWpPnlS/5PIX8Iwe8D4p856PUQ5iN2hqLRwIzVu1r/RkOpjPJs/2Owvo1uYsxosqQCyq9dtZHOh
 3gtJTWQSuZT5k0c61qo2b8zF4WfctriUAlUTlRB1XI+qZASKSoNdE0o5HPyGeMXwt7spFm4bsUt
 R0eWZEayO61f9NMMeADAv0YyV1dJJo942OaFy9ruw6eOjaIsLzMRIUyw3lInkVBvbkwd8lwG+2K
 BjITWoUraPHPlXnottNFD7jZt5NFr6kJH+5/ZZyR3Zxdc+dpn2/uo29f3rgWRKgWDfocVLiF3/9
 CmJmBdUCuUCj8lrOu4Q==
X-Proofpoint-GUID: at5lITksk51AeMMF6JZ7bcYmwQaKPp2r
X-Proofpoint-ORIG-GUID: at5lITksk51AeMMF6JZ7bcYmwQaKPp2r
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-11-30_04,2026-11-30_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 bulkscore=0 lowpriorityscore=0 malwarescore=0
 phishscore=0 spamscore=0 adultscore=0 suspectscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2611300063
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=philmd@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 27/11/26 15:40, Thomas Huth wrote:
> There is no machine left that is using hw_compat_4_1[], so the array
> and the "virtio-pci"->"x-pcie-flr-init" setting can be removed now.
> 
> Signed-off-by: Thomas Huth <thuth@redhat.com>
> ---
>   include/hw/core/boards.h       |  3 ---
>   include/hw/virtio/virtio-pci.h |  4 ----
>   hw/core/machine.c              |  5 -----
>   hw/virtio/virtio-pci.c         | 13 +++----------
>   4 files changed, 3 insertions(+), 22 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

