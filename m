Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0A40606A682
	for <qemu-devel@archiver.kernel.org>; Mon,  7 Dec 2026 04:41:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ic0nAMDd;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VjmK7qSU
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xaQWk-0002gX-7Y; Sun, 06 Dec 2026 23:40:38 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xaQWi-0002gL-Mt
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 23:40:36 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xaQWg-0004yT-HR
 for qemu-devel@nongnu.org; Sun, 06 Dec 2026 23:40:36 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B7473B82481612
 for <qemu-devel@nongnu.org>; Mon, 7 Dec 2026 04:40:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=NlBH6bXJu+m7ifHH0DwpbL
 gA2bOSag+NWDse8WBcGzs=; b=ic0nAMDdRMwLgqRsGGwFmfQhGbW+qLcoh5jOTw
 X3mcyHnC5vWtg1ylv51mzwgDJz4onHslu8Ak3lj1/OLVCulK732XFqOwRHGfzBJX
 TTp7Oj8b5+8LfiCngFcvRqEnPh3UlTyF3Kyx0iOK2G9vHoD5un546dMH1B1zQMfD
 bUifkOW4qOupQB3VOvsUDpOqNTUm/YapHF0mofFcDnkoTDEFJnkU1AXZy/ayhpZb
 cDaZm+/rC+VOMzmjxQEfmF+x1QXGrDPiGw4CSD1V51sj3zgV3eyolDFpvSe7i1iF
 8nhA34rziKBWThoahnZ6cpNKfgNgxfz9i/c9hVwfA6HPkI2A==
Received: from mail-ot1-f70.google.com (mail-ot1-f70.google.com
 [209.85.210.70])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jcbk55g4w-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Mon, 07 Dec 2026 04:40:30 +0000 (GMT)
Received: by mail-ot1-f70.google.com with SMTP id
 46e09a7af769-862ad1e3959so1888390a34.2
 for <qemu-devel@nongnu.org>; Sun, 06 Dec 2026 20:40:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796618430; x=1797223230; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=NlBH6bXJu+m7ifHH0DwpbLgA2bOSag+NWDse8WBcGzs=;
 b=VjmK7qSU8iFCfoqjDVIlvmW0fWvq41/7lrigQtTmG2RCUibFOvF2c6zep/AFbGWael
 Ug9+0JyxZRLw85QWTaW9Btzvln3QEKI+SeBd8kHfd6lx6OjAl8Pa3TG3SqOWmOKL8ip8
 g36hzTq8l2O7d/MFHa3ss8sa5gs7cJYCgWLPqblJ+sWBVQMx/uhcFAzwuz7ykwgz7K0w
 iocj+JhRI/VGP8gCe0lYtg261w+vXYhX4K1W65TU1udiJMQaafdape3opslbS7ZVZHaz
 Tl90sROGb0Kky3ze1ZCNc9HAw1c11xPXWpbN8pcWYE5D7yt5Ovzx4wKUAuekNXlRn/+t
 IwKA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796618430; x=1797223230;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=NlBH6bXJu+m7ifHH0DwpbLgA2bOSag+NWDse8WBcGzs=;
 b=bDdWiWnu+69ZuMwM3jyPgjTm4XmBqOiy02ID+4I+VbvK7DENuXIlazaWTiDpexL627
 vuGxVTEZyA1kF5mmeYuDVfyDSbFHCRigmCwj1Mpcislw6Yn1mvbHYAYwMbqnvqMkTn5H
 P0TRDK1eeTc/T2NvGWgy4vxU29rFG3GSuV404ZNS6bmYx6bZBFKPedhpKnqHVYVbZOOK
 kylP0fi0C8xOiSJianuMAbXP1KIudCGBsP7/4VupZrBYHI3GTr4lUUEAjE+b0Sfiugmi
 Q6bYkKsSVYa5HJ+dMXNuKmUCC5+WviAkmAA3AgkbVVynav+57fS94Et5ciDfbSuN78fe
 pD+g==
X-Gm-Message-State: APuU4Z8PAc9VTJY++mV8buPf/DUq1sx6RjkiqLNVAzMT2528GlKAqd6B
 cQg7fK1sgJSUP/twq4xxSeYE72N/N/x635mAA+0U4xpvxGklX5mwK4l6aZLQGAzxCEQ0ziEidwE
 NGSl4VpYwtvTlxY07Wk53cyVfPDYlR5rxYZaRQCRrMO+Fc4DcwdvKVOfR05Qd7+q9lQ==
X-Gm-Gg: AZFdTZd8w1cAjwHIiX7CAWU89z7AO1gJJeq948cq5fWxuKyo1INdDPrLMP8aoBRUQwY
 nHTdhe34BR53m9Cfu3yHThoQZpu9FpjZlVogr5I0LsIqbmvNPvhQK0ALJ2mr8hC4lLk+xbEmMyn
 1nt19w6xOxns3Fv1o3DLAnLN06pZNuWfCNwz0fx2NcTNPyFSbPXYnWpLfjo7XJnGrWjr8C8CpX5
 rWd0xrb8AyPUqTqp0REZER6LKHEwFUz0hrlDJHTFP5ScUnCfl8ak7fWOHpcAy9o0afv/jTsIW6p
 sSOAF5ZiUGp0/RmHle2l5v+cGgu1DBGcTkeIMsUCxB/6WrpslUD7VZQru1hDvMX12iXh8CT1tPp
 Nxc0h21hMDxxZs7ICD80dW0gx+4AGh1tz3j6B9wD+Fr6C6mTdfg/AbjMVLHaX8OX7pV040BNCjv
 2vhsRY/1uiTjssyUyZwnL02A==
X-Received: by 2002:a05:6830:6512:b0:863:acd7:a758 with SMTP id
 46e09a7af769-863f89c3a2dmr8125251a34.18.1796618429664; 
 Sun, 06 Dec 2026 20:40:29 -0800 (PST)
X-Received: by 2002:a05:6830:6512:b0:863:acd7:a758 with SMTP id
 46e09a7af769-863f89c3a2dmr8125239a34.18.1796618429213; 
 Sun, 06 Dec 2026 20:40:29 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 46e09a7af769-863f8351063sm10023734a34.23.2026.12.06.20.40.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 06 Dec 2026 20:40:28 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Brian Cain <brian.cain@oss.qualcomm.com>,
 Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>
Subject: [PATCH for-12.0 v2 0/1] Hexagon: systests + linux boot test
Date: Sun,  6 Dec 2026 20:40:26 -0800
Message-Id: <20261207044027.1768670-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX45IX67SPEoQT
 ffm5p7dwShEnduqvwkjOoL3MCmFnIvn8fviA2LXHIoiLjjblKIM61vMgh7i747W/eHqIdk54UGz
 dfkAtwzGXgSE0AyF7BSgsoAMjM88F3E=
X-Authority-Analysis: v=2.4 cv=S51MU4sP c=1 sm=1 tr=0 ts=6b1638be cx=c_pps
 a=7uPEO8VhqeOX8vTJ3z8K6Q==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=qy0RcrZUo8bgPuO64UEA:9 a=QEXdDO2ut3YA:10
 a=EXS-LbY8YePsIyqnH6vw:22
X-Proofpoint-GUID: NmA-Dmj7UTBN9QILYOF5W8n5EZWLJc2a
X-Proofpoint-ORIG-GUID: NmA-Dmj7UTBN9QILYOF5W8n5EZWLJc2a
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDAxMCBTYWx0ZWRfX6o5OnxxP+fEX
 IHSVmCHUrXemyhbqW4+QimBBHDkLrTRZY6s+UCcMZ0BCIseYT4WkPwTMedFK+Sa7Len1RWsJHtZ
 SrmzI0ze34gxNHCP770/dZcaqA5Sw7KyZT9XMmeAUK+h6K/sqW1mwaYZOiuP6Yx0kRtCVHlg8aY
 kPKOXwXR923o8uPLPC4ByRxr8PFmwFnadNiKpxPCFp9GsO3K2vsFtT5mw+oo75BLHMx+JSlxiKy
 JOROgNqexp4C/hgTpXGkBMvQnyX3QfxOCe0YJrxNc/q6jjX9LiffrHc9kuxfmg25Ho/S2s85DUC
 KFkWXbsfeC7/E8kC8RefUyy/jicwYgfe4j+mC1qGjr2eZMo3BUtQNLQYNyCdkmpSaDwF5+FBcK6
 Dze/07kD1qoqZEYOiLxKiU4Pr4eqryv8oWZy+p5GG5zDR6grN4fJyeBV7JygcZdXU87I74vVaY+
 F7RNMAF8F8wV70i56AQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_01,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 phishscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 bulkscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070010
Received-SPF: pass client-ip=205.220.168.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0a-0031df01.pphosted.com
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
X-Spam-Status: No, score=-14.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxhcmdlIHN1aXRlIG9mIHN5c3Rlc3RzIHByb3ZpZGVkIGluIHRoZSB0YXJiYWxsIGhhdmVu
J3QgYmVlbiBydW4sCndlcmUgd2FpdGluZyBmb3IgZml4ZXMgKyBmZWF0dXJlcyB0byBsYW5kLiAg
VGhvc2UgdmFyaW91cyBmaXhlcy9mZWF0dXJlcwpsYW5kZWQgdGhyb3VnaG91dCAxMS4yIGFuZCBu
b3cgd2UgY2FuIHJ1biB0aGUgb21pdHRlZCB0ZXN0cy4KCkFsc286IGEgbGludXggYm9vdCB0ZXN0
CgpGb3IgdjIsIHVwZGF0ZWQgaDIvbG9hZGxpbnV4IHJlZmVyZW5jZSB0byB2MC4zLjkgZm9yIHFl
bXUtaGV4YWdvbi10ZXN0aW5nCm1haW4gYnJhbmNoIHRhZyArIGgyIGJ1Z2ZpeC4KCnYyIGlzIHJl
dmlld2VkOiB3aWxsIGJlIGluY2x1ZGVkIGluIGFuIHVwY29taW5nIHB1bGwgcmVxdWVzdCB3aGVu
IDEyLjAKZGV2ZWxvcG1lbnQgb3BlbnMuCgp2MTogaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvcWVt
dS1kZXZlbC8yMDI2MTIwMTE5NDgzOS4yNzY0MzAxLTEtYnJpYW4uY2FpbkBvc3MucXVhbGNvbW0u
Y29tLwoKQnJpYW4gQ2FpbiAoMSk6CiAgdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uOiBydW4gdGhl
IHJlc3Qgb2YgdGhlIHRlc3RzCgogdGVzdHMvZnVuY3Rpb25hbC9oZXhhZ29uL21lc29uLmJ1aWxk
ICAgICAgICB8ICAgMiArCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9hcmNoX3Rlc3Rz
LnB5IHwgIDk2ICsrKysrKystCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9saW51eC5w
eSAgICAgIHwgIDYyICsrKysrCiB0ZXN0cy9mdW5jdGlvbmFsL2hleGFnb24vdGVzdF9zeXN0ZXN0
cy5weSAgIHwgMjQwICsrKysrKysrKysrKysrKysrKystCiA0IGZpbGVzIGNoYW5nZWQsIDM5NCBp
bnNlcnRpb25zKCspLCA2IGRlbGV0aW9ucygtKQogY3JlYXRlIG1vZGUgMTAwNzU1IHRlc3RzL2Z1
bmN0aW9uYWwvaGV4YWdvbi90ZXN0X2xpbnV4LnB5CgotLSAKMi4zNC4xCgo=

