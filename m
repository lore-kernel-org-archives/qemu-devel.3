Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D01F8606A31A
	for <qemu-devel@archiver.kernel.org>; Sat, 12 Dec 2026 15:51:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=l2pkewEm;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=C7jd6n8g
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xcPMk-0006Bp-EE; Sat, 12 Dec 2026 10:50:30 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMg-00068Y-Am
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:26 -0500
Received: from mx0b-0031df01.pphosted.com ([205.220.180.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xcPMe-0005sL-LV
 for qemu-devel@nongnu.org; Sat, 12 Dec 2026 10:50:26 -0500
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BC59IFT2987408
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:23 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
 QwGSB4asQnFpOeL1G6VLAw/FEhsyX9QkmV50oXWN6M8=; b=l2pkewEmpDj5B8jy
 3AOOAGuVyVSTTTWqtZbErZwnrSbK6KDZCFQQVvqY8qXbR1hsrpIYPTlNwvdm/GQQ
 cXhKiNZts2UPwSXaLvn3mSAp3Zv3xVHdx9aFID2MHPsetcDGnKipuz/81hGJ1x+o
 0+1zCcsCy0DOgB6B8emPexq89dFCVw3ys2TYpUlmTb8EuUy2w4UZrctkuVCoq7d9
 1HnKQMbjcKJqU/UJVM/baFU3OxckYJIuUQZV1yh37vjWpJ8BJMMo+Ag/N8qaSF91
 gP+z+NBD2bV6hpwBjXfW0vCNygc8M+TOymbg6QnHiNmVKhV6lmdeLFVEwbx/b8qI
 4fN42A==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com
 [74.125.82.200])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyfh90pg-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 15:50:23 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id
 5a478bee46e88-30bcb065bfdso2520770eec.0
 for <qemu-devel@nongnu.org>; Sat, 12 Dec 2026 07:50:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1797090623; x=1797695423; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=QwGSB4asQnFpOeL1G6VLAw/FEhsyX9QkmV50oXWN6M8=;
 b=C7jd6n8ggKfCbYD3pkdE1w1qpu3EGxeXkIhsqNwlidmt/Q2vEs7mYHf0eOf3Znc1eT
 068d/wP3h34gsTjxln4s9B6u3iADGGlfDytg+4n7GdYMkQLYOwJMwGtWPVyeoi919RMI
 JW28ijMXk+dENMEB/rZAsyBUpZzfhQhPpDQx51XRkRdZ4qde3dU5jC9+xBVh9Iyt2P+Y
 IqfkigFwH2MCQipg10hoJfpMGsfXdRTAXmD2H+pBLOn7HwRyeXoQ0w5WPzlpoPSz9pPz
 1qjYf6Vy7RxD5dzn/yEMGIUZ73IvvDmQRdLktHEbwOJ4z89T0oAQcEE7U8L9UqnwzoXg
 Ut7g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797090623; x=1797695423;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=QwGSB4asQnFpOeL1G6VLAw/FEhsyX9QkmV50oXWN6M8=;
 b=rnQ7VjU/k+5D7XXmyfprRefj4vqDp6ugyDKATuS3+P9d6Nn4VrTU9Wxv+db58VvCaS
 R7tngdOM4L6GWb8xbX4BfHEtm60cgZciXiCl0jFK9UPsj3lD1BtTre7IRi6SD3VLkqYL
 U42Ivny47w653W8jz5MPp/osQG067AG6/J0UJD3SW00yqzUY2DrqyH+Au1pzlWC++U6S
 liiyd1P7ovnrRWmghuzQCf84cc2KIXfIZzpvYQRsB8fJGBc3V2jozabk1wt07nIKsUH1
 ymGH7QLhbzzAJMkWmS9j6jkKKUQruzSGrqPvxfDIB3QbcHByBlk5WHjTJxQE0wMF6tpu
 XcCg==
X-Gm-Message-State: AB4q+uHnhN0bDQG3hx+x7DFsuLW/wouoLrNrNHYglacKl5RO4Gh5ZLZR
 6Qa8J58iBMu54Jb7Ezq5bz53jbSr9TAWvvw9P+T8Cx/iW34HAjPjYW6GOGObo1IVa84YrR1FDwE
 35VgCCBosG348xjo+V3E6Z8gOVq8u6VfUfYEfQ6Y8WwrCGKHO7ELPYZUBlNUhc2XFfw==
X-Gm-Gg: AZFdTZcQzMG/p/ETpSB0Oiul1eavwQwTMKmmqwZDASrrCVuYCb/k1nuFizR+xJl+raw
 QZIer5ANLyw60ugsMw1EJiApneKhQB55B2JKhZ2sd8cRDbbY6o/0RX6DcleJGvl3gKOKUSs3aF7
 rIrk7cFHWDAuYPJcwQKrwlQqelW0bqs0GwsymuWYluorV2IXF56Rf+pAojAycNt0ORp0NSMYJX9
 z+Ykp0fSQ+hl0bqCJKjk2Zlt+HJb34sRWkE5kbpLLILmMIKJ8QPvMlE5aSQXlz/FhjWBegplukd
 +j5FmjpE1f5MPxCFIdwfLO94h3JeZdax+no52yfDZQbdVJXnn4XAb5jZEHXCjfUP3AYQM2xQ3l/
 7WVZOyvEloEh67TBtMlPYH9fl8D0mUkm51PnBi6iFOqXrvKtrkP3Nify/o7oVOECbCJrwPPKC1f
 beJb6UygyLlQJ+2FlMCOvU
X-Received: by 2002:a05:7300:c86:b0:389:e2c2:9705 with SMTP id
 5a478bee46e88-389f6239c41mr2259881eec.4.1797090622615; 
 Sat, 12 Dec 2026 07:50:22 -0800 (PST)
X-Received: by 2002:a05:7300:c86:b0:389:e2c2:9705 with SMTP id
 5a478bee46e88-389f6239c41mr2259860eec.4.1797090622024; 
 Sat, 12 Dec 2026 07:50:22 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 5a478bee46e88-389f758f6a2sm8275412eec.9.2026.12.12.07.50.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 12 Dec 2026 07:50:21 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH 09/11] tests/tcg/hexagon: fix the qf32 test of qfloat_v81 with
 some compilers
Date: Sat, 12 Dec 2026 07:50:04 -0800
Message-Id: <20261212155006.1321281-10-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
References: <20261212155006.1321281-1-brian.cain@oss.qualcomm.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfXzu0QDSmvUKjB
 z1kOtwBjECjdNxs5zxmgZnJnCuwwZQVLsS3xMfekaG3ClNoU4yFjN1XarzFmjB4UdfZHdquDiYN
 oawScBwT1ZScGp0HFxEfL/OHkNI1rMQ1DyxYlT3yCv41VMChn9eHTwb6/WQVZfKjqhhQUZNsE14
 n8rGmwaTu3dWYCo6qEHuEtTljlqx+u2aVdsOnTBAzFNo3x9jW2/KQUJDCnsF9oX0DNfpXwXc9Mt
 2Sa23k8rUdnxOViT1URCpvmmrHKri9ms8fhAnO/M6KJJxYnYUe9wpNSoyJgHw92OHOJnVoQyrHQ
 aisCOzQuDl5eRqTu1L1UdD6bXLL6X5c7Z1ErznPWiuXeHa4KlEtfvFVlGLTwh3Vo/RzcOTSqEy6
 EexjRL5f7SC2rMvSMNoAXndkUG8OP0hMDLtQPBg+DtfjKAV0KsrxW2Vn6DtwJdT6J1Dj45fRz7g
 u0e1RE/wYhPU64p9UwA==
X-Proofpoint-GUID: diMWl5mlIurJmtD5T0c75D3oqt9lzEfK
X-Proofpoint-ORIG-GUID: diMWl5mlIurJmtD5T0c75D3oqt9lzEfK
X-Authority-Analysis: v=2.4 cv=M6nYuCws c=1 sm=1 tr=0 ts=6b1d6d3f cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=bKiA2-QiZmzTL3Ws:21 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=1ohusnvi03XD0cyPVmEA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDA2MiBTYWx0ZWRfX4V8QEPsU7BDr
 EasFSmSn8tnlOfeeY0/a/NkljYQ3i24tygBtPN4GwJOB1bKAQP8fiEoNQY1rEUOQtCrOJSQjVsH
 72L+QrWAgAnC7kUPBnArDqKrGghfxis=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 lowpriorityscore=0 malwarescore=0 adultscore=0
 spamscore=0 suspectscore=0 phishscore=0 bulkscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612120062
Received-SPF: pass client-ip=205.220.180.131;
 envelope-from=brian.cain@oss.qualcomm.com; helo=mx0b-0031df01.pphosted.com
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

U29tZSBjb21waWxlcnMgY29weSB0aGUgSFZYX1ZlY3RvclBhaXIgYmV0d2VlbiB0aGUgbXVsdGlw
bHkgYW5kIHRoZQpjb252ZXJzaW9uLCB3aGljaCBicmVha3MgdGhlIHFmIHZhbHVlcy4gIERvIGJv
dGggaW4gb25lIGFzbSBzdGF0ZW1lbnQuCgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlh
bi5jYWluQG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGVzdHMvdGNnL2hleGFnb24vcWZsb2F0X3Y4
MS5jIHwgMjAgKysrKysrKysrKysrKysrLS0tLS0KIDEgZmlsZSBjaGFuZ2VkLCAxNSBpbnNlcnRp
b25zKCspLCA1IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3Rlc3RzL3RjZy9oZXhhZ29uL3Fm
bG9hdF92ODEuYyBiL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92ODEuYwppbmRleCAxYjIyMzk0
MjhiNi4uM2E2NmFjNmU5NWEgMTAwNjQ0Ci0tLSBhL3Rlc3RzL3RjZy9oZXhhZ29uL3FmbG9hdF92
ODEuYworKysgYi90ZXN0cy90Y2cvaGV4YWdvbi9xZmxvYXRfdjgxLmMKQEAgLTEzMywxMyArMTMz
LDIzIEBAIHN0YXRpYyB2b2lkIHRlc3RfcWZfbmVnYXRpdmVfcG93ZXJfb2ZfdHdvKHZvaWQpCiAg
ICAgY2hlY2tfb3V0cHV0X3coX19MSU5FX18sIDEpOwogfQogCisvKgorICogVGhlIHFmMzIgcGFp
ciBtdXN0IGdvIGZyb20gdGhlIG11bHRpcGx5IHRvIHRoZSBjb252ZXJzaW9uIHdpdGhvdXQgdGhl
CisgKiBjb21waWxlciBjb3B5aW5nIG9yIHNwaWxsaW5nIGl0OiBhIGNvcHkgb2YgYSBxZiByZWdp
c3RlciBpcyBub3QgYSBxZiB2YWx1ZQorICogYW5kIHNvbWUgY29tcGlsZXJzIGNvbnZlcnQgaXQg
dG8gc2YgYXJvdW5kIHRoZSBjb3B5LCB3aGljaCBnaXZlcyBhCisgKiBkaWZmZXJlbnQgcmVzdWx0
LgorICovCiBzdGF0aWMgdm9pZCB0ZXN0X3FmMzJfYmZfY29udmVyc2lvbih2b2lkKQogewotICAg
IEhWWF9WZWN0b3Igb25lID0gUTZfVl92c3BsYXRfUigweDNjMDAzYzAwKTsKLSAgICBIVlhfVmVj
dG9yUGFpciBxZiA9IFE2X1dxZjMyX3ZtcHlfVmhmVmhmKG9uZSwgb25lKTsKLSAgICBIVlhfVmVj
dG9yIHJlc3VsdCA9IFE2X1ZiZl9lcXVhbHNfV3FmMzIocWYpOwotCi0gICAgbWVtY3B5KG91dHB1
dCwgJnJlc3VsdCwgc2l6ZW9mKHJlc3VsdCkpOworICAgIGFzbSB2b2xhdGlsZSgKKyAgICAgICAg
InIwID0gIzB4M2MwMDNjMDBcbiIKKyAgICAgICAgInYwID0gdnNwbGF0KHIwKVxuIgorICAgICAg
ICAidjM6Mi5xZjMyID0gdm1weSh2MC5oZiwgdjAuaGYpXG4iCisgICAgICAgICJ2NC5iZiA9IHYz
OjIucWYzMlxuIgorICAgICAgICAidm1lbXUoJVtvdXRdKSA9IHY0XG4iCisgICAgICAgIDoKKyAg
ICAgICAgOiBbb3V0XSAiciIoJm91dHB1dFswXSkKKyAgICAgICAgOiAicjAiLCAidjAiLCAidjIi
LCAidjMiLCAidjQiLCAibWVtb3J5Iik7CiAgICAgZm9yIChpbnQgaSA9IDA7IGkgPCBNQVhfVkVD
X1NJWkVfQllURVMgLyAyOyBpKyspIHsKICAgICAgICAgZXhwZWN0WzBdLnVoW2ldID0gMHgzZjgw
OwogICAgIH0KLS0gCjIuMzQuMQoK

