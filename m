Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25E8F606A329
	for <qemu-devel@archiver.kernel.org>; Fri, 11 Dec 2026 19:36:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MxfOay4/;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=h5sAjmpw
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xc6PA-0006av-5X; Fri, 11 Dec 2026 14:35:44 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc6P1-0006Zz-GN
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:35:37 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xc6Ox-0002jE-Ji
 for qemu-devel@nongnu.org; Fri, 11 Dec 2026 14:35:32 -0500
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BBHsnII3591906
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:35:26 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 gslX7BQCxVZNiBLvR1jUXdPPKOnrvDWo5eGK/3z3Jko=; b=MxfOay4/taseywJ/
 4yb6J1Tar/RTF2ZElPe3Xv9+JnLb74nU+j00YVAn5EoDkSvufitt/VsbhvYGH9Mk
 sDR4xxZX9h4fiCwDPozG7lirPL78e4R9ndAesZEEvXEYNAZCX3Nz+Cbdlh0g+sze
 R4LEkfxWKAzpqWRGSsVosBcQcTt8dApR0IT7NXCO938f0gGw3FwVVKyMWW/rAWWT
 vWCDigYDfmhsfyJJrXyUn1TNFS7IPFQZZhBJP++oc7ogrp9ujNAz0f38/T9A7c2n
 HlkxukjAUKbikdnKuEv74GqwzykYo7YFc/BBmmnlQpAS5h5t6JvSLU3p5kG9Rho2
 Fd4/1A==
Received: from mail-pf1-f200.google.com (mail-pf1-f200.google.com
 [209.85.210.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgp098bjc-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 19:35:26 +0000 (GMT)
Received: by mail-pf1-f200.google.com with SMTP id
 d2e1a72fcca58-8e1b177df04so814397b3a.0
 for <qemu-devel@nongnu.org>; Fri, 11 Dec 2026 11:35:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797017726; x=1797622526; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gslX7BQCxVZNiBLvR1jUXdPPKOnrvDWo5eGK/3z3Jko=;
 b=h5sAjmpwqTV+vewdgwvcs/+asUtdig8bEJH+IKB0ABzkxlGgrUCOFley9e2oiiDJCZ
 giHwzncZjyVYq3GcYkJuII8c43qUXpZu/M64dNMJh2m8soXM74UsxL7cc7vVbjmcBJ4S
 RoOwDybezeEHwYZ5d9AlnC9g+q5dRweG7Df9uHP7RFO9mZzjH4aU19yOY6ApSXx62Q4h
 6aKGMTOGT09YErZ/7fIM6UeTnphABdt2At1tkEG0VJCzpZRWX5NeqVA2PEykOAnkAPyn
 M0QLnCXvC46+6+9H6KSmTmq94SB/ONXx7AWg+dVwunnXSlTOfQQZndGfTYnkD9Fbjjci
 siDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797017726; x=1797622526;
 h=content-transfer-encoding:content-type:in-reply-to:from
 :content-language:references:cc:to:subject:user-agent:mime-version
 :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=gslX7BQCxVZNiBLvR1jUXdPPKOnrvDWo5eGK/3z3Jko=;
 b=PQLhnZrZgZbGsh65kHO+UeKynmUTjJN0SXZPBMPeuqcqDwIN6Du2At6bVy70FBRmj0
 HaVj1n3IZqNHqDEIfiNtG9AuQfMTA92UC2WPL/FANkl+uyKyvzMsYljLI5zdCrPMevtg
 k1xQTYGarniZ6iBsnxb7AxA/EAGMpjyDDF2/dqb27d7YK3dkJD8hndgLXONbRoEPHUft
 l6vtZtx+9yWxgw4QgXKSvQ8Mk/V0akHuxaVl3FRh45Or0RkSEzTcm/AfVMfYDkqHIkyi
 2xv3CzLc5w0qkngJBSO7u2x0EYo3t0aMmTr/CbCL9kfqgKt+JNIz3ZZBY/YHCGO7tjYE
 8wFw==
X-Forwarded-Encrypted: i=1;
 AL+hErFV18PwNX6m1Y12kfE66Ly5Saktgtg1Pvz6zYTyvFzEJSF6pDXu9orpbSgF6OnHccHkKaP9MvyFCB8T@nongnu.org
X-Gm-Message-State: AB4q+uEXTf5A5qP91q+b9xH5wFcAz4FJllwLxR/HqQktnmlg0PqQzo0q
 cUdYtY29nJA+d5KjcR4TIAMeJo1V7RmahsKGZGGY0S5smPJvIvukxl2oULYF4omYHQ7nrnfC5GU
 XbfMo84q/JUgE4J6epoPU0wPEEgnOw+4hcZDK66fbQ19ZRou5HjvpP0DGjggFgT6agg==
X-Gm-Gg: AZFdTZcQn/nuGIWjWI8OIDjFKpJeOvsgy/ktvLswKqVLtft1sJmU/7yuWY37oL1jyOM
 uwbij99NVtRlKdm99Jc34tPZUCTPEs5blViqdjX0Hxrvwln7JfsdT89t+3SSLpwnKiQxSPUJHQA
 T6Q7WT5TT9dbKvKK9YDxFm30uRjH/kzzRlECnrLRlq/25CbJyetIFSzwFw7lAqrtNN5AYNWrow2
 ew8tAwvgQF/8z6RfSNGvZHrdSw89IAkQEwiQThsiq5LgKzfZA9SBEEav5fp6qrKJ5fitkMEER5+
 qQrYo5BxiIaQGrjIRV19uRJ8AgBUy8YOt3mnD/YBlvClxVPVWKu3wNZG6c1DWKUGHeuw8t7CM0s
 0d9VDL5T6XJwLEbAwv1z6s8AZayk1tPurLH8q47wnMKwxugNKXlKxwcCwfz70lNqEa1NQNAawbX
 6xdjZrPfsNWFyO+cgE03S4hqZ+lu+5Wctt
X-Received: by 2002:a05:6a00:e8e:b0:874:705d:f65d with SMTP id
 d2e1a72fcca58-8e7c809696amr3173224b3a.43.1797017725697; 
 Fri, 11 Dec 2026 11:35:25 -0800 (PST)
X-Received: by 2002:a05:6a00:e8e:b0:874:705d:f65d with SMTP id
 d2e1a72fcca58-8e7c809696amr3173210b3a.43.1797017725077; 
 Fri, 11 Dec 2026 11:35:25 -0800 (PST)
Received: from [10.55.173.162] (177.sub-174-237-83.myvzw.com. [174.237.83.177])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-8e94ebf8cffsm153915b3a.37.2026.12.11.11.35.23
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Fri, 11 Dec 2026 11:35:24 -0800 (PST)
Message-ID: <e3d58346-eb09-4867-9276-e95351f11264@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 13:35:22 -0600
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] target/hexagon: report architecture name to gdbstub
To: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>, qemu-devel@nongnu.org
Cc: qemu-stable@nongnu.org
References: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
Content-Language: en-US
From: Brian Cain <brian.cain@oss.qualcomm.com>
In-Reply-To: <20261211193314.3297648-1-pierrick.bouvier@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-ORIG-GUID: 3CaOSTpY6tz5Pb7AkwyMpGPK-Zo2akyd
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX5JOlvUoNQobj
 ApMKG5HwlwZj4yMW1tJdzKZkD9mL8LDnzo3DY5CMHgyhiQ6Lt1ArmWRqG57r/o0rqyguU5T6HrX
 dXIY/9yscM9FPi9YdJpjA4xjqMIPZzgg8o6GjG7+xnQWtVXg0+cxTkPhR2p2+4a3O6MmW2BgZlR
 UoQDwgJb1HxZNYronJZUEmLXVyIcinMnwCKkfuAwnh2V4qKuAH1yupJXo9sJRvDw1/jUztbyd6Y
 OPfLa/ZfC3vYmx87pER8So588i+zEpx15pPFXKOL1/e2Sd91D8w30UlK04nixl1wA7677HwJVcI
 NEIyJ5Yqppd5xxoCFA0F2wSSglcmUVmiGFzRKPXTXmNOldxAtyQuFOUtunwmN2pgJoMADeBjlpI
 jyHyocefIJk8EBtHYI6qwBtYZJCes8BzJ7R5n6k1WurgpM1tWciclG+BIng/Uy8/34kmNXPa7Ny
 PB1C4rrldynkv8Qe27g==
X-Proofpoint-GUID: 3CaOSTpY6tz5Pb7AkwyMpGPK-Zo2akyd
X-Authority-Analysis: v=2.4 cv=bsrZl0ai c=1 sm=1 tr=0 ts=6b1c507e cx=c_pps
 a=mDZGXZTwRPZaeRUbqKGCBw==:117 a=IrPmVLJTwBOe3sxCQMkRsg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=wqEgQTWfvPkh1L_K6LYA:9 a=QEXdDO2ut3YA:10
 a=zc0IvFSfCIW2DFIPzwfm:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA3NyBTYWx0ZWRfX880gKJ5PQbhR
 XQ426mH6sgaGAwz44Pjq5b34bpCHENjAm+jhSak7lEBAf8J+41IgxpnCsDi6QD4r5AHV7AmfL9W
 LFnhakw3JiGVWDMi3vqLC3Nokqd3r8c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_04,2026-12-11_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 phishscore=0 clxscore=1015 lowpriorityscore=0 bulkscore=0
 spamscore=0 suspectscore=0 adultscore=0 priorityscore=1501 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110077
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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


On 12/11/2026 1:33 PM, Pierrick Bouvier wrote:
> Without gdb_arch_name, target.xml contains no <architecture> element,
> only xi:include of hexagon-core.xml, hexagon-hvx.xml and hexagon-sys.xml.
>
> LLDB only follows those includes when it already knows the target
> architecture. When connecting with gdb-remote before any module is
> loaded, it does not, so it never reads any register description and
> fails with "the debug server did not describe any registers". Stops
> are then reported as SIGTRAP with no pc, and breakpoints can't be
> matched.
>
> Report "hexagon" as architecture name, so LLDB can use it as triple.
>
> Signed-off-by: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
> ---
>   target/hexagon/cpu.c | 6 ++++++
>   1 file changed, 6 insertions(+)


Reviewed-by: Brian Cain <brian.cain@oss.qualcomm.com>

