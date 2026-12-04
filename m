Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 649C6606A330
	for <qemu-devel@archiver.kernel.org>; Fri,  4 Dec 2026 15:44:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WzFG0ya6;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MK1SSTow
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xZVSS-00034P-Jt; Fri, 04 Dec 2026 10:44:24 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xZVSR-00033n-Ff
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:44:23 -0500
Received: from mx0a-0031df01.pphosted.com ([205.220.168.131])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <brian.cain@oss.qualcomm.com>)
 id 1xZVSP-0005kd-Pl
 for qemu-devel@nongnu.org; Fri, 04 Dec 2026 10:44:23 -0500
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
 by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6B4EQeEN3162778
 for <qemu-devel@nongnu.org>; Fri, 4 Dec 2026 15:44:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
 cc:content-transfer-encoding:content-type:date:from:message-id
 :mime-version:subject:to; s=qcppdkim1; bh=S+BI6/dYwnDTWE8j47aSQh
 IHBWhyG39Lk1w62yibpWM=; b=WzFG0ya65nXtZvKaUDVZiKjuW4B9V48RW/jpkW
 jwz4P+CF1hTVxvClWRjUYJiRUAnvq+iwQK3a6H6mlkue1qln3CiYnV7RotMYpfzr
 WyDNSYSlE6v5VIfam2pZo0n1V3rcFCSvQm9hG2OLQuJDonvFsqoiSXOEQ1pI+2BP
 UIKyR6tfYl6YdlvKd4kO7TLojc8Q8jZIox9dNOwypbudI4RVy2MNyuDsypUKNlP1
 rRJGUqMynFz7ljSPlA3YUvP1xQJOjXKM2gsfWrcFehVcsLNm6z8cbR6I8KoR7aAf
 gC1G0mzZwqeJ5bJTF3wnWQ7tTQkfJZrNyKc4N7IWa4xiR6rw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
 by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7r1vmw-1
 (version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 15:44:18 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id
 a92af1059eb24-1b56c696405so3130137c88.1
 for <qemu-devel@nongnu.org>; Fri, 04 Dec 2026 07:44:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oss.qualcomm.com; s=google; t=1796399057; x=1797003857; darn=nongnu.org;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=S+BI6/dYwnDTWE8j47aSQhIHBWhyG39Lk1w62yibpWM=;
 b=MK1SSTow2Ftt2iQpuzOSQ/Foll/MjUKvMJYimeMWg5roVugJbSphprFAG8m9/fePYs
 YDPqVavIwxpKcRfDW30RyzofkInWAaRQQkw+do8Dxm7KS9YxRdId4d1hwm07wgLm8d5m
 JLXQmzoYaeUVSfHKtrnA5z+rugoRE0ZftZAYqxQExrKoskW/vkFbaIcXaDD7DZdmXANu
 3ktcmc2R/hafd18ddJoatKUFFMoi66IuQ8MiXaa4EC0TDNOOMe1aIho/CFsLKpi3AkA6
 UAzPsrHp33PYl8nJZNPju99NktOibBJZm75oDjO9LiAHRunzxzLRf/ur67e6iuXKFXqi
 tV1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796399057; x=1797003857;
 h=content-transfer-encoding:content-type:mime-version:message-id:date
 :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=S+BI6/dYwnDTWE8j47aSQhIHBWhyG39Lk1w62yibpWM=;
 b=QktZs5pskW30U70X6LgkaVEIMZqy/sy2ToJEPOa6uGcoWG3ecAFx+qn35hQx4BUBhM
 TEyxfm3fvACZ6KPAGc3RGzpLnulFVgIlMJtvOUNzJPLk40Kci83kxmMWnXf8NKoH+7tt
 vRMQw8rVKuBVunFlLZAPB0yrZ7wUEysr/BYZYn5D7lpBiMnKeSX0dGp+PZxyn25jNCVz
 47xgXn9wW2Df1MU6OMx0MMSFSZzWSf6n9o/ZbAZWGxHwWw4izOfUGUIW6UkBCUOfYXuV
 HkzQ2BTGFKN0fVi47J0nqND2WaZcENJVHtWDC3zr2s2oVkxEBzoj7Vs4erWbC5snCEh5
 TiOg==
X-Gm-Message-State: APuU4Z/lQABd1jExgocmgB32fxWiISxwJOKKiMjdbt3V/YXIkzhsnEyv
 N8OT3s8WL6qof7Zd4KyQ8kSlpJss9tNqduHotWybVsYrqvEz4cUkY1qkLth+dDe41gMeywBFcgf
 hYDjlbHGYxMuErOQVdDq12MtkN/ECA8xPM6vLFR+klLVjyoKr5uKRabDlvr51+Rt8tA==
X-Gm-Gg: AZFdTZfi9N+Ru3quiLh83SDrdssNvM02FA1Oeq6fo4KqNWY58Br7ud443ce6YlRRlt8
 9YJ5sbvvZDUM+Byyi+zm9ldX0y5l2Si3isgCyKJw5Kf6Wex8vU9k7XfjhVdETAMHQbjY1+KuIir
 bSqj0VJW7YNus8iOvgMe0494TzhA5E1mJ8CKSKZ9038O1r05455a7B93JkrBpdtu2XR4Baxrwuo
 3FUTQVZzrQVPl7kPyXq8V2meER5MfTChic1dHGIf9OH4fyA6lF+HAkIS2Lv/v6EoFPPuXGvSylN
 Be/5OmhZ0Ywe8ZqBg9k0k0bHr2souQG5pkAXen3SihKb+etqyRNx4w4MG288qbW8p+pd4Up1YsM
 KFZ3pRYxKeXewAh1iBjC4vBwy2WZHwSMKLhR+N+3ft/ak2C2PDb0XkYHnmNwwI7zh83VXmoP82j
 snjNbE5dtXovWTfSxY/uGSRA==
X-Received: by 2002:a05:701b:220b:b0:1b5:25e:9582 with SMTP id
 a92af1059eb24-1b5d7112d55mr2322002c88.37.1796399057303; 
 Fri, 04 Dec 2026 07:44:17 -0800 (PST)
X-Received: by 2002:a05:701b:220b:b0:1b5:25e:9582 with SMTP id
 a92af1059eb24-1b5d7112d55mr2321979c88.37.1796399056628; 
 Fri, 04 Dec 2026 07:44:16 -0800 (PST)
Received: from hu-bcain-lv.qualcomm.com (Global_NAT1.qualcomm.com.
 [129.46.96.20]) by smtp.gmail.com with ESMTPSA id
 a92af1059eb24-1b5d642e254sm8480340c88.4.2026.12.04.07.44.15
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 04 Dec 2026 07:44:16 -0800 (PST)
From: Brian Cain <brian.cain@oss.qualcomm.com>
To: qemu-devel@nongnu.org
Cc: Pierrick Bouvier <pierrick.bouvier@oss.qualcomm.com>,
 Fabiano Rosas <farosas@suse.de>, Paolo Bonzini <pbonzini@redhat.com>,
 Laurent Vivier <lvivier@redhat.com>,
 Brian Cain <brian.cain@oss.qualcomm.com>
Subject: [PATCH for-12.0] tests/qtest/qcom-dsp-test: don't leak the test paths
Date: Fri,  4 Dec 2026 07:44:15 -0800
Message-Id: <20261204154415.3751410-1-brian.cain@oss.qualcomm.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX9Iv+XC8IFxJz
 IODziFl5gS3uMIsatGdvuqHt8M5y/j1nAUQwKyBBJpMKzCrK3WMK3bulCKtwxJZPmISQZSK90bK
 xUvQPag2ZwuGGfbc6aET51TGdR0pBevcyn/Ld9Geh+7DyNQ5vUGXhyId4wrKTDtzpTz+HFF4m26
 jlHeiW9x4WTIREsOGmvtBoxYhaKeZF4XAa3TT5bpclyG33Ha5K986cf1V0UxI0iXpaLCy9jngo2
 LAY/bM5GFxMPFcgzM3VX/+LZkV6lcHEYLrRYGl+cB+bGkw40qhS1dc9cBzAza/o4rhAtEKLWwrD
 x4LubYBgH8wnlZJdM+Ow34erkEdKcUMzbjrnYgz8Grlke+hNbisR2Yn1jcQqMoEPpMYEOKudPL6
 dKDVVnPhwvhfxJS7bjAL9/8A3jIFaeowi8Re7RoyjQyPfnMk0Axxx/PbOkd/FKv+Yp4YhrhDCHB
 z3nZPvOhIszaVYlJdPg==
X-Authority-Analysis: v=2.4 cv=VsC2kO2n c=1 sm=1 tr=0 ts=6b12dfd2 cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=ouPCqIW2jiPt+lZRy3xVPw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=hGWcL5QDeEt3GGjQUEgA:9 a=QEXdDO2ut3YA:10
 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-ORIG-GUID: zWrSdJxzUIiHyIaAUcHNjMuvhXxURdcB
X-Proofpoint-GUID: zWrSdJxzUIiHyIaAUcHNjMuvhXxURdcB
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA2MiBTYWx0ZWRfX0zLyVk5GYO2r
 VIST69JqacIF03OJ5RNC1JMX/ZKtkIbhR0qFTYGvxcR5DXjdRWh7lZOIb/oYSj1kthRtX2MiDLL
 I0AkU27ovSNvmxql/A71jy4saNSl3PA=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 bulkscore=0 spamscore=0 lowpriorityscore=0
 phishscore=0 impostorscore=0 malwarescore=0 priorityscore=1501 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040062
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

VGhlIGxvb3Agb3ZlciB0aGUgbWFjaGluZXMgYXNzaWducyB0aGUgcGF0aCBvZiBlYWNoIHRlc3Qg
dG8gb25lIHZhcmlhYmxlIHRoYXQKaXMgZ19hdXRvZnJlZSwgc28gb25seSB0aGUgbGFzdCBwYXRo
IGlzIGZyZWVkIGFuZCBMZWFrU2FuaXRpemVyIGZhaWxzIHRoZQp0ZXN0LiBVc2Ugb25lIHZhcmlh
YmxlIGZvciBlYWNoIHBhdGguCgpTaWduZWQtb2ZmLWJ5OiBCcmlhbiBDYWluIDxicmlhbi5jYWlu
QG9zcy5xdWFsY29tbS5jb20+Ci0tLQogdGVzdHMvcXRlc3QvcWNvbS1kc3AtdGVzdC5jIHwgMTYg
KysrKysrKysrLS0tLS0tLQogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgNyBkZWxl
dGlvbnMoLSkKCmRpZmYgLS1naXQgYS90ZXN0cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMgYi90ZXN0
cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMKaW5kZXggOWNjYTZhODM1ZDAuLmQ3NmVlZjAwZGMyIDEw
MDY0NAotLS0gYS90ZXN0cy9xdGVzdC9xY29tLWRzcC10ZXN0LmMKKysrIGIvdGVzdHMvcXRlc3Qv
cWNvbS1kc3AtdGVzdC5jCkBAIC05NywxNCArOTcsMTYgQEAgaW50IG1haW4oaW50IGFyZ2MsIGNo
YXIgKiphcmd2KQogCiAgICAgZm9yIChzaXplX3QgaSA9IDA7IGkgPCBBUlJBWV9TSVpFKHFjb21f
ZHNwX21hY2hpbmVzKTsgaSsrKSB7CiAgICAgICAgIGNvbnN0IGNoYXIgKm5hbWUgPSBxY29tX2Rz
cF9tYWNoaW5lc1tpXTsKLSAgICAgICAgZ19hdXRvZnJlZSBjaGFyICpwYXRoID0gTlVMTDsKKyAg
ICAgICAgZ19hdXRvZnJlZSBjaGFyICpjb25zb2xlX3BhdGggPQorICAgICAgICAgICAgZ19zdHJk
dXBfcHJpbnRmKCIvcWNvbS1kc3AvJXMvY29uc29sZSIsIG5hbWUpOworICAgICAgICBnX2F1dG9m
cmVlIGNoYXIgKnNsb3RzX3BhdGggPQorICAgICAgICAgICAgZ19zdHJkdXBfcHJpbnRmKCIvcWNv
bS1kc3AvJXMvdmlydGlvLXNsb3RzIiwgbmFtZSk7CisgICAgICAgIGdfYXV0b2ZyZWUgY2hhciAq
ZHJpdmVfcGF0aCA9CisgICAgICAgICAgICBnX3N0cmR1cF9wcmludGYoIi9xY29tLWRzcC8lcy9k
ZWZhdWx0LWRyaXZlIiwgbmFtZSk7CiAKLSAgICAgICAgcGF0aCA9IGdfc3RyZHVwX3ByaW50Zigi
L3Fjb20tZHNwLyVzL2NvbnNvbGUiLCBuYW1lKTsKLSAgICAgICAgcXRlc3RfYWRkX2RhdGFfZnVu
YyhwYXRoLCBuYW1lLCB0ZXN0X2NvbnNvbGUpOwotICAgICAgICBwYXRoID0gZ19zdHJkdXBfcHJp
bnRmKCIvcWNvbS1kc3AvJXMvdmlydGlvLXNsb3RzIiwgbmFtZSk7Ci0gICAgICAgIHF0ZXN0X2Fk
ZF9kYXRhX2Z1bmMocGF0aCwgbmFtZSwgdGVzdF92aXJ0aW9fc2xvdHMpOwotICAgICAgICBwYXRo
ID0gZ19zdHJkdXBfcHJpbnRmKCIvcWNvbS1kc3AvJXMvZGVmYXVsdC1kcml2ZSIsIG5hbWUpOwot
ICAgICAgICBxdGVzdF9hZGRfZGF0YV9mdW5jKHBhdGgsIG5hbWUsIHRlc3RfZGVmYXVsdF9kcml2
ZSk7CisgICAgICAgIHF0ZXN0X2FkZF9kYXRhX2Z1bmMoY29uc29sZV9wYXRoLCBuYW1lLCB0ZXN0
X2NvbnNvbGUpOworICAgICAgICBxdGVzdF9hZGRfZGF0YV9mdW5jKHNsb3RzX3BhdGgsIG5hbWUs
IHRlc3RfdmlydGlvX3Nsb3RzKTsKKyAgICAgICAgcXRlc3RfYWRkX2RhdGFfZnVuYyhkcml2ZV9w
YXRoLCBuYW1lLCB0ZXN0X2RlZmF1bHRfZHJpdmUpOwogICAgIH0KIAogICAgIHF0ZXN0X2FkZF9k
YXRhX2Z1bmMoIi9xY29tLWRzcC9zbTg5NzUtbnNwL3RjbSIsIE5VTEwsIHRlc3RfdGNtKTsKLS0g
CjIuMzQuMQoK

