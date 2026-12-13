Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 542DF606A327
	for <qemu-devel@archiver.kernel.org>; Sun, 13 Dec 2026 22:40:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=XW+Dj3mT;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ZLGGHT/v
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcsEQ-00056a-W1; Sun, 13 Dec 2026 17:39:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsEQ-00056L-5K
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:39:50 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <philmd@oss.qualcomm.com>)
 id 1xcsEO-0003qz-LH
 for qemu-devel@nongnu.org; Sun, 13 Dec 2026 17:39:49 -0500
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BDLqF6t3629810
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:39:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 GEHZmsGgfTo93MNO6O8SVXR3u+sji6WJ5BP/OYymns4=; b=XW+Dj3mTqy5xyUx8
 dHa5T1ChX4UC56CUFKmFrTzJ7sL7FMkpoybPJzxg96aAtc4oGTACGa56h5Mb5nu4
 EwUqbu/zj9+mNqTC5sQ+c7k7Q0oqFyVs68+X+GO3anpYPv3DbtL6UlEuLCUU/JOa
 Y0Wkgn5oTbDIqOSkOEr3nahFUW+ceSJSKeKHw4dozXnC3SSJU5oWvVBMvCRA1b9d
 NC1Jp/ImM16xaXhSOWl0J4kbo470ZT9CBxQpgeEvW8qlGCIgruTpWZcCw5sVpQed
 OJLAdeoJDxIKXtL0+g4SLddlEvmSL5E/kirwIKxpIFj8AtYokgQvOCt1PpYU/4kz
 011avg==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com
 [209.85.160.197])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyhkume6-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 22:39:47 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id
 d75a77b69052e-55c5cbc838aso75521651cf.3
 for <qemu-devel@nongnu.org>; Sun, 13 Dec 2026 14:39:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797201587; x=1797806387; darn=nongnu.org;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=GEHZmsGgfTo93MNO6O8SVXR3u+sji6WJ5BP/OYymns4=;
 b=ZLGGHT/vXZCe2KjGBOwMRSFiHwQMToSH4CBAmh6wZsxe1kOD38XrYxdN5i8/w4JTSL
 K4++HATWleR481U6LQCMLE/VzgEPav1lDsJImJYNLG+t8K+6kONtIQ6BVi/oIQTZzDC6
 Kw+OLDCQb/9NAJ57CQvShgUQ4jlVzRd3+8A609FPYARzJ8rkL0k+XcvLoH1wwmOJ+m9D
 FQVNJM5FPz/rBkNOFU662mTlVl+MT9PwvqmAlJqxZ57yoq514mrViC7vf13P74p/fShV
 cwOc3BTBNZbIh/ehzIVRCkIva0UAB+iytTkFgAshQB9qCrccih+DeLc6CBbq42EMsifp
 pQWA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797201587; x=1797806387;
 h=content-transfer-encoding:content-type:in-reply-to:from:references
 :to:content-language:subject:user-agent:mime-version:date:message-id
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=GEHZmsGgfTo93MNO6O8SVXR3u+sji6WJ5BP/OYymns4=;
 b=CxWQ19W1dWSyw4X7CK6JfPAnZ1kibvW7p9RGaM7GJbTwS5MfbukteSO9se/a+HFq+9
 O2xRJxDexu6cTnrd+P4dVu5g4vfr5ACWKiSnI+3GjKyWICT022dYfEgJmgY3WmiufXYu
 x/YyQpn9b84cnORCO0fgHH4r0llPjb/Va8r1Ls6YG7ddvOPB0W0kF3aJqcP4cqKxNtFB
 0DjKonUmqrtUxwuOo3PqNo8kNm3U7orRuy/RgtDyPCEtYl7BEVBfpFdb96toQT2KDqbL
 JtTtuyh/aCA8GYqwp8nZOdI2qjJK54aKS+gLjxxkdahHJFm+Sv5D7lJPvWuNhKjAOZhf
 Wfyg==
X-Forwarded-Encrypted: i=1;
 AL+hErFg2g0NKF/V7aZ4CxqDuTKHxrApvNZMBAatqsMeMWhKLREt1I4u5EG8pc6S085XKdWDvNE6GdThyhMv@nongnu.org
X-Gm-Message-State: APuU4Z//3+GT5WOGlKLrwdTTLqx12KvE3y1pPzcaBJQcrumUuBlNAtyi
 CX4PfhfLwhLsL5t0hAd4nEGVhbeDIaVrzhB44l+BkB1b9balQD+tP7N+d2PdY4OnZmwDKQP9ILV
 PxW+fbHicq0xorHOCCIcJwsPk22I6BEqQ06Ww6XUleLOCp8/PfV8APglgNXJTDFJpqw==
X-Gm-Gg: AZFdTZdM7nex//v9JztIP77ESIMRpRXpAFmquVts0UsI7CZreRRkgEuOqTuS1RbqNYc
 312isXawJYT0OH1R8Rx1vDnEDznjShH948/K0k8Yi5jhC/mbZJcE8A+MEWnpygp1GZRUjnxBH5Q
 gaPjI4+huXb8wj+g93vc26RiMuFCxJ2SEHJRziwcpfuDTGm8zene1tk3HgGQtCpM0TeUwqqXDAQ
 1vNkWpee29o7O1liKSy8p35htXGjxYITkUDpnqbbp9Z9ujZKVoUk9/v6EO5Q287hsa79/FG1+3x
 wAZxhy7u5gm74HkrAowSFB+xxEoVVY6oJlbfKeFBt54FbNzWVNohUFttD1k8FboaHcbUEoa0Lkz
 2w5Uad4X+yIvlKzMNqrF3c1Q9Ebwm5N/trQyGxdD34Gh1zbpRB1Db5PWq482UXJo+w0YH1cAysc
 ZgDUXrcXMNA7yYY/W0lA==
X-Received: by 2002:ac8:5a4c:0:b0:55d:3350:d260 with SMTP id
 d75a77b69052e-55eab582f69mr76141931cf.22.1797201586949; 
 Sun, 13 Dec 2026 14:39:46 -0800 (PST)
X-Received: by 2002:ac8:5a4c:0:b0:55d:3350:d260 with SMTP id
 d75a77b69052e-55eab582f69mr76141691cf.22.1797201586530; 
 Sun, 13 Dec 2026 14:39:46 -0800 (PST)
Received: from [192.168.69.207] (pmd666.hd.free.fr. [82.67.153.177])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bd5d98f8c9sm72309835e9.12.2026.12.13.14.39.45
 (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
 Sun, 13 Dec 2026 14:39:45 -0800 (PST)
Message-ID: <cd4cb3fa-33fa-4163-9b58-225521b53dcd@oss.qualcomm.com>
Date: Sun, 13 Dec 2026 23:39:45 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 02/51] accel/tcg: Split out tlbfast_flush_locked
Content-Language: en-US
To: Richard Henderson <richard.henderson@linaro.org>, qemu-devel@nongnu.org
References: <20261211234202.2345016-1-richard.henderson@linaro.org>
 <20261211234202.2345016-3-richard.henderson@linaro.org>
From: =?UTF-8?Q?Philippe_Mathieu-Daud=C3=A9?= <philmd@oss.qualcomm.com>
In-Reply-To: <20261211234202.2345016-3-richard.henderson@linaro.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX4AUVL7RekrQK
 qvj5uVed7+d22jhoPooFoj+PwGg3u1yTYK26LRPaYAWsszdt7IK5V2bQH36Ud3vA84Iz9/yuAN/
 QkeG45OfaWHjth6Feq7MfFJgI35Bx7E=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEzMDA4OSBTYWx0ZWRfX3NcfX55SBw+b
 HwZ5F/58iNCi4QRxNyVGRINACA6XucbJQyVzM+mOco2dcuL3+iqAVSQmLEXYidkaNl/q0o5MarK
 EHFEo/jPED3jNAD729XSBXKi1E6lzlWh/LVGFLDyNrYYKA8FvujnX3kNZ16cGHpGGMARAd3Y/rp
 otN07DONeFUAxazGxdmjl3K+7ePKiuR1j37OF0gaAxYygTTgAUSx4HzkmOfhc2Bv4nTTj28tyec
 ki5hwzZI4WgvfUyp8fD573tMc5s5SqY5cWc5V5aXQZV/egxabfR1qOzT8MQSwmWXcqH1kawxirB
 4uMfJw4ZL2G1On7+8ce/fHb4rlwrTyctvc+NZJ+VmdgPwQy5m1xbdaO48VU59Fy9BH029WaavXr
 aMNs3qvX/otau2eGZ4KJNmN7kE4KSD7RFgr47eunSCjeONYlHeWvrMrYFQjZOyMqrK1MMoZaDLa
 KoXk8Ca2L7h2l15sMLg==
X-Proofpoint-GUID: NXu8EYwmJHxakJpuKFRHgbQkZHQUpKCO
X-Authority-Analysis: v=2.4 cv=Uo72pOwB c=1 sm=1 tr=0 ts=6b1f1eb3 cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=nz36NW0qrpeEijYxj/H2Ew==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=M51BFTxLslgA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=KKAkSRfTAAAA:8 a=EUspDBNiAAAA:8 a=1tSEMpTH9XP_W59IOagA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=a_PwQJl-kcHnX1M80qC6:22 a=cvBusfyB2V15izCimMoJ:22
X-Proofpoint-ORIG-GUID: NXu8EYwmJHxakJpuKFRHgbQkZHQUpKCO
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612130089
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/12/26 00:41, Richard Henderson wrote:
> We will have a need to flush only the "fast" portion
> of the tlb, allowing re-fill from the "full" portion.
> 
> Signed-off-by: Richard Henderson <richard.henderson@linaro.org>
> ---
>   accel/tcg/cputlb.c | 9 +++++++--
>   1 file changed, 7 insertions(+), 2 deletions(-)

Reviewed-by: Philippe Mathieu-Daudé <philmd@oss.qualcomm.com>

