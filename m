Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EEC76606A33C
	for <qemu-devel@archiver.kernel.org>; Fri, 18 Dec 2026 12:53:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=ibm.com header.i=@ibm.com header.a=rsa-sha256 header.s=pp1 header.b=pg68HPHz
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <qemu-devel-bounces@nongnu.org>)
	id 1xeXRz-0000da-Io; Fri, 18 Dec 2026 07:52:43 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeXRx-0000cx-4d; Fri, 18 Dec 2026 07:52:41 -0500
Received: from mx0a-001b2d01.pphosted.com ([148.163.156.1])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <asahu1x@linux.ibm.com>)
 id 1xeXRu-00088W-K4; Fri, 18 Dec 2026 07:52:40 -0500
Received: from pps.filterd (m0353729.ppops.net [127.0.0.1])
 by mx0a-001b2d01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIC0DYf3775510; Fri, 18 Dec 2026 12:52:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=ibm.com; h=cc
 :content-transfer-encoding:content-type:date:from:in-reply-to
 :message-id:mime-version:references:subject:to; s=pp1; bh=U3jJFj
 +OuEIYjFFvKltzl+efueXkbrSElAEW70hGuSs=; b=pg68HPHztNjAWdyAv0UdMq
 o+2OKb2FuyjAsbDHw6JmPERezlFXSFVyIQhXSfGnoD/W9GE90Pw5ZUmtoOcZ9sRE
 essu8TtOkE/xMopidFx0MBi1WPXYEXk7fYUTJD1e4M18xXPZ5fAp0r6zaNqNJJF+
 XwkveMqAGCa5TrwNTgDD/0bjT/z1A6z6mzQxYVJ94V/8cj7X6eBS3PfoyXBggMSa
 h8bLgPsr/jlN24J+gTHqK+dCZxy1pLltFheJhrBpGvxrBCTsJGDhD6XUMtQM+Gve
 TcylVbNT8lnoZhLZeOV8+/42viw1OtzSQt0zFG3ZqFfl/XyIGCB6DCYIkeIEZe9w
 ==
Received: from ppma23.wdc07v.mail.ibm.com
 (5d.69.3da9.ip4.static.sl-reverse.com [169.61.105.93])
 by mx0a-001b2d01.pphosted.com (PPS) with ESMTPS id 4jgyen0t72-1
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:52:35 +0000 (GMT)
Received: from pps.filterd (ppma23.wdc07v.mail.ibm.com [127.0.0.1])
 by ppma23.wdc07v.mail.ibm.com (8.18.1.11/8.18.1.11) with ESMTP id
 6BIBnHVR4126062; Fri, 18 Dec 2026 12:52:34 GMT
Received: from smtprelay07.dal12v.mail.ibm.com ([172.16.1.9])
 by ppma23.wdc07v.mail.ibm.com (PPS) with ESMTPS id 4jmbh05ghu-1
 (version=TLSv1.2 cipher=ECDHE-RSA-AES256-GCM-SHA384 bits=256 verify=NOT);
 Fri, 18 Dec 2026 12:52:34 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (smtpav02.wdc07v.mail.ibm.com
 [10.39.53.229])
 by smtprelay07.dal12v.mail.ibm.com (8.14.9/8.14.9/NCO v10.0) with ESMTP id
 6BICqXiQ26739400
 (version=TLSv1/SSLv3 cipher=DHE-RSA-AES256-GCM-SHA384 bits=256 verify=OK);
 Fri, 18 Dec 2026 12:52:33 GMT
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 14EE95805B;
 Fri, 18 Dec 2026 12:52:33 +0000 (GMT)
Received: from smtpav02.wdc07v.mail.ibm.com (unknown [127.0.0.1])
 by IMSVA (Postfix) with ESMTP id 143FA5805F;
 Fri, 18 Dec 2026 12:52:27 +0000 (GMT)
Received: from [9.39.17.103] (unknown [9.39.17.103])
 by smtpav02.wdc07v.mail.ibm.com (Postfix) with ESMTP;
 Fri, 18 Dec 2026 12:52:25 +0000 (GMT)
Message-ID: <d3646d14-d7fe-46d8-864d-8717a3774825@linux.ibm.com>
Date: Fri, 18 Dec 2026 18:22:24 +0530
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/4] tests/functional/ppc64: add pseries security caps
 test
To: Anushree Mathur <anushree.mathur@linux.ibm.com>,
 Harsh Prateek Bora <harshpb@linux.ibm.com>,
 =?UTF-8?Q?C=C3=A9dric_Le_Goater?= <clg@redhat.com>,
 Nicholas Piggin <npiggin@gmail.com>, qemu-devel@nongnu.org,
 qemu-ppc@nongnu.org
Cc: Thomas Huth <thuth@redhat.com>, Amit Machhiwal <amachhiw@linux.ibm.com>,
 Miles Glenn <milesg@linux.ibm.com>,
 Aditya Gupta <adityag@linux.ibm.com>, misanjum@linux.ibm.com,
 Chinmay Rath <rathc@linux.ibm.com>, Utkarsh Verma <uverma@linux.ibm.com>
References: <20261124110030.30097-1-anushree.mathur@linux.ibm.com>
 <20261124110030.30097-3-anushree.mathur@linux.ibm.com>
Content-Language: en-US
From: Aniket Sahu <asahu1x@linux.ibm.com>
In-Reply-To: <20261124110030.30097-3-anushree.mathur@linux.ibm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-TM-AS-GCONF: 00
X-Proofpoint-Reinject: loops=2 maxloops=12
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfX5rNBTZ7/Nxch
 pKe/FWht3YR2nU9OH+DgS1nJtl7APBhvnzp0iL5gIIdCdLbYbqhLFlnktf2f22JWiNxCAiaTr+j
 vKiFsOyiiKTrOzhzY0BL0Gfzqk5K+zc=
X-Proofpoint-GUID: HdM_YonRdxY_OT40dlmU3-l2vAWXq--a
X-Authority-Analysis: v=2.4 cv=Z4N5j3RA c=1 sm=1 tr=0 ts=6b252c94 cx=c_pps
 a=3Bg1Hr4SwmMryq2xdFQyZA==:117 a=3Bg1Hr4SwmMryq2xdFQyZA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=RnoormkPH1_aCDwRdu11:22 a=uAbxVGIbfxUO_5tXvNgY:22 a=VnNF1IyMAAAA:8
 a=RUb66nHFPt7xCKYcQ8EA:9 a=QEXdDO2ut3YA:10
X-Proofpoint-ORIG-GUID: yQ7zCHOn1K0gsd8TEIMh1eWAOTHzCiiB
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0OSBTYWx0ZWRfXyl5I9x95YbPD
 Gl1Ov1mOD8HdX32auFzUJEJFewQqIzAoawNGU3lo8jM6v23Ws+/hZxeZk4YpqOzUxVmqIFMmazh
 N1lB/LW/m9DJAC1Tr4v7ZBBS2dWQasz+9D7XBl0o758ZfvQUPeq8ksQP3v9huunXvdGlI4zgWzZ
 5d9Y8ZiH07WQyXkWtoTES+uIgziR2N6rkwhqXlo67AhlThntz2j5krWewSHgGJtk1HD4FsrfUmW
 bGpHQOzkpsa/jL4uXZjOuosgQ2kXYHafAWJo3N31MFtj2Ii8dHY/p4NMaKzy2pBGah9kMPSc10E
 cTghMWQFSsBriYQUAi1sstaQSHekD/ilaCj7QG2cD+bE1xQZ6Da7tMpFWpWKD5MQveyJbMDNFgn
 8zcRoqV549oeaSAqvYKd0Lm4YA0degZ3edpnSCgExMAToalWVCUM4lxByd9z+74lfFPomT3hzfq
 XMHa/gTp+CgklrXgQIw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 clxscore=1015 malwarescore=0 phishscore=0 adultscore=0
 suspectscore=0 impostorscore=0 priorityscore=1501 spamscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612180049
Received-SPF: pass client-ip=148.163.156.1; envelope-from=asahu1x@linux.ibm.com;
 helo=mx0a-001b2d01.pphosted.com
X-Spam_score_int: -26
X-Spam_score: -2.7
X-Spam_bar: --
X-Spam_report: (-2.7 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_EF=-0.1, RCVD_IN_DNSWL_LOW=-0.7,
 RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
X-Spam-Status: No, score=-15.5 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 24/11/26 4:30 PM, Anushree Mathur wrote:
> Add a quick functional test (no Linux boot required) that checks that
> the pseries machine type accepts its security capability options and
> reports them back with the configured values, and that backward-compatible
> versioned machine types can be instantiated, using the QMP interface.
>
> Each test starts QEMU with -S (halted) so no firmware or kernel is
> needed.  The tests cover:
>
>    * test_pseries_in_query_machines: pseries appears in query-machines
>      and is marked is-default=true.
>    * test_pseries_security_caps_override: cap-cfpc, cap-sbbc, cap-ibs
>      and cap-ccf-assist overrides are accepted, the machine starts and
>      qom-get on /machine returns the values that were set.
>    * test_pseries_nested_hv_cap: cap-nested-hv=on is accepted and
>      qom-get reports it as on.
>    * test_pseries_compat_7_2/9_2/10_0: versioned compat machines can be
>      instantiated and are not marked is-default.
>    * test_pseries_cap_hpt_max_page_size: cap-hpt-max-page-size is
>      reachable via the QOM tree at /machine.
>
> All tests complete in under 5 seconds each and are registered in the
> tests_ppc64_system_quick list.
>
> Signed-off-by: Anushree Mathur <anushree.mathur@linux.ibm.com>
> ---
> v3: check the cap-cfpc, cap-sbbc, cap-ibs, cap-ccf-assist and
> cap-nested-hv values with qom-get instead of only checking that QEMU
> starts; dropped the redundant "pseries" from the -machine arguments;
> the compat machine check now looks at is-default (is-current is not a
> query-machines field, so the old assertion could never fail).
>
>   tests/functional/ppc64/meson.build          |   1 +
>   tests/functional/ppc64/test_pseries_caps.py | 169 ++++++++++++++++++++
>   2 files changed, 170 insertions(+)
>   create mode 100755 tests/functional/ppc64/test_pseries_caps.py
>
> diff --git a/tests/functional/ppc64/meson.build b/tests/functional/ppc64/meson.build
> index 45468087cb..d91209f041 100644
> --- a/tests/functional/ppc64/meson.build
> +++ b/tests/functional/ppc64/meson.build
> @@ -14,6 +14,7 @@ test_ppc64_timeouts = {
>   
>   tests_ppc64_system_quick = [
>     'migration',
> +  'pseries_caps',
>     'vmstate',
>   ]
>   
> diff --git a/tests/functional/ppc64/test_pseries_caps.py b/tests/functional/ppc64/test_pseries_caps.py
> new file mode 100755
> index 0000000000..2b2d33229f
> --- /dev/null
> +++ b/tests/functional/ppc64/test_pseries_caps.py
> @@ -0,0 +1,169 @@
> +#!/usr/bin/env python3
> +# Copyright (c) 2025 IBM Corporation
> +#
> +# SPDX-License-Identifier: GPL-2.0-or-later
> +
> +from qemu_test import QemuSystemTest
> +
> +
> +class PseriesCapsTest(QemuSystemTest):
> +    """
> +    Quick (no-boot) tests for pseries machine capabilities.
> +
> +    Each test starts QEMU with -S (halted) so no firmware or kernel is
> +    needed.  The tests exercise the QMP interface to verify that:
> +
> +      * The machine type is visible in 'query-machines' output.
> +      * Known security capability properties (cap-cfpc, cap-sbbc,
> +        cap-ibs, cap-ccf-assist, cap-nested-hv) are accepted and read
> +        back with the values that were set.
> +      * Versioned compat machines (pseries-7.2, pseries-9.2 and
> +        pseries-10.0) can be instantiated and are not marked
> +        is-default.
> +      * cap-hpt-max-page-size is reachable via the QOM tree.
> +    """
> +
> +    timeout = 30
> +
> +    # ------------------------------------------------------------------ #
> +    # Helpers
> +    # ------------------------------------------------------------------ #
> +
> +    def _launch_stopped(self, machine='pseries', extra_args=None):
> +        """Launch QEMU paused (-S) for the named machine and return."""
> +        self.set_machine(machine)
> +        self.vm.add_args('-S', '-nodefaults')
> +        if extra_args:
> +            self.vm.add_args(*extra_args)
> +        self.vm.launch()
> +
> +    def _query_machine_info(self, name):
> +        """Return the entry from query-machines that matches *name* or alias."""
> +        machines = self.vm.cmd('query-machines')
> +        for m in machines:
> +            if m['name'] == name or m.get('alias') == name:
> +                return m
> +        return None
> +
> +    # ------------------------------------------------------------------ #
> +    # Test: basic pseries machine is visible in query-machines
> +    # ------------------------------------------------------------------ #
> +
> +    def test_pseries_in_query_machines(self):
> +        """pseries (latest) must appear in query-machines output."""
> +        self._launch_stopped('pseries')
> +        info = self._query_machine_info('pseries')
> +        self.assertIsNotNone(info,
> +                             'pseries not found in query-machines output')
> +        # The default/latest versioned machine carries is-default=True.
> +        self.assertTrue(
> +            info.get('is-default', False),
> +            'pseries alias should be marked is-default=true',
> +        )
> +
> +    # ------------------------------------------------------------------ #
> +    # Test: security cap overrides are accepted without error
> +    # ------------------------------------------------------------------ #
> +
> +    def test_pseries_security_caps_override(self):
> +        """
> +        Verify pseries accepts all well-known security cap overrides.
> +
> +        These are the options used by the KVM nested-HV path in
> +        test_hv.py.  Check that QEMU starts cleanly and that each
> +        capability reads back through qom-get with the value that was
> +        set on the command line.
> +        """
> +        caps = (
> +            'cap-cfpc=broken,'
> +            'cap-sbbc=broken,'
> +            'cap-ibs=broken,'
> +            'cap-ccf-assist=off'
> +        )
> +        self._launch_stopped('pseries', extra_args=['-machine', caps])
> +        for name in ('cap-cfpc', 'cap-sbbc', 'cap-ibs'):
> +            self.assertEqual(
> +                self.vm.cmd('qom-get', path='/machine', property=name),
> +                'broken',
> +                f'{name} should read back as broken',
> +            )
> +        self.assertFalse(
> +            self.vm.cmd('qom-get', path='/machine',
> +                        property='cap-ccf-assist'),
> +            'cap-ccf-assist should read back as off',
> +        )
> +
> +    # ------------------------------------------------------------------ #
> +    # Test: nested-HV cap is accepted
> +    # ------------------------------------------------------------------ #
> +
> +    def test_pseries_nested_hv_cap(self):
> +        """pseries must accept cap-nested-hv=on and report it as on."""
> +        self._launch_stopped(
> +            'pseries',
> +            extra_args=['-machine', 'x-vof=on,cap-nested-hv=on'],
> +        )
> +        self.assertTrue(
> +            self.vm.cmd('qom-get', path='/machine',
> +                        property='cap-nested-hv'),
> +            'cap-nested-hv should read back as on',
> +        )
> +
> +    # ------------------------------------------------------------------ #
> +    # Test: versioned compat machines can be instantiated
> +    # ------------------------------------------------------------------ #
> +
> +    def _test_compat_machine(self, version_str):
> +        """
> +        Helper: launch a versioned compat machine and verify that the
> +        name appears in query-machines and that it is not marked
> +        is-default (the default is always the latest version).
> +        """
> +        self._launch_stopped(version_str)
> +        info = self._query_machine_info(version_str)
> +        self.assertIsNotNone(
> +            info,
> +            f'compat machine {version_str!r} not found in query-machines',
> +        )
> +        # query-machines only reports is-default for the default (latest)
> +        # machine, so it must be absent or False for a compat machine.
> +        self.assertFalse(
> +            info.get('is-default', False),
> +            f'{version_str} should not be marked is-default=true',
> +        )
> +
> +    def test_pseries_compat_7_2(self):
> +        """pseries-7.2 (vmstate reference version) can be instantiated."""
> +        self._test_compat_machine('pseries-7.2')
> +
> +    def test_pseries_compat_9_2(self):
> +        """pseries-9.2 can be instantiated."""
> +        self._test_compat_machine('pseries-9.2')
> +
> +    def test_pseries_compat_10_0(self):
> +        """pseries-10.0 can be instantiated."""
> +        self._test_compat_machine('pseries-10.0')
> +
> +    # ------------------------------------------------------------------ #
> +    # Test: cap-hpt-max-page-size is reachable via the QOM tree
> +    # ------------------------------------------------------------------ #
> +
> +    def test_pseries_cap_hpt_max_page_size(self):
> +        """
> +        Verify that pseries exposes cap-hpt-max-page-size in its
> +        machine properties (it is used by migration compat checks).
> +        """
> +        self._launch_stopped('pseries')
> +        # query-machine-props is not a real QMP command; we use the
> +        # object model instead.
> +        props = self.vm.cmd('qom-list', path='/machine')
> +        prop_names = [p['name'] for p in props]
> +        # The property should be reachable via the QOM tree.
> +        self.assertIn(
> +            'cap-hpt-max-page-size', prop_names,
> +            'pseries /machine must expose cap-hpt-max-page-size via QOM',
> +        )
> +
> +
> +if __name__ == '__main__':
> +    PseriesCapsTest.main()

LGTM!

Reviewed-by: Aniket Sahu <asahu1x@linux.ibm.com>


