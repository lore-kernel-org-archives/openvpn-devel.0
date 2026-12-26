Received: from lists.sourceforge.net (lists.sourceforge.net [216.105.38.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BCE08606A31A
	for <openvpn-devel@archiver.kernel.org>; Sat, 26 Dec 2026 14:37:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lists.sourceforge.net header.i=@lists.sourceforge.net header.a=rsa-sha256 header.s=beta header.b=LOLt51rT;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sourceforge.net header.i=@sourceforge.net header.a=rsa-sha256 header.s=x header.b=BOnPc9ss;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=sf.net header.i=@sf.net header.a=rsa-sha256 header.s=x header.b=fbZdEFJB;
	dkim=neutral header.d=openvpn.net header.i=@openvpn.net header.a=rsa-sha256 header.s=google header.b=G8IlJf+M
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=lists.sourceforge.net; s=beta; h=Content-Type:Cc:Reply-To:From:
	List-Subscribe:List-Help:List-Post:List-Archive:List-Unsubscribe:List-Id:
	Subject:MIME-Version:Message-ID:References:In-Reply-To:To:Date:Sender:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	List-Unsubscribe-Post:List-Owner;
	bh=r/0onB1d5gr+Bj02ZPMC3l6MPhXdNP/3yOiHusk6EGc=; b=LOLt51rT1ZYatxDxVD0FHOA2Qp
	pMq+XpQil7vrI31yDyBYpvSabDHwZgPLqAEwLPh9CqHyabnQsA7HsveWTBveMPT3XbV8dRFr9wUKa
	N7HsWCJBPggtyIi6Qp4YkCCdA7Wxl1agOV6D21fT43wkQf1CKH/BpIZcSytJHtFzzBRM=;
Received: from [127.0.0.1] (helo=sfs-ml-3.v29.lw.sourceforge.com)
	by sfs-ml-3.v29.lw.sourceforge.com with esmtp (Exim 4.100.1)
	(envelope-from <openvpn-devel-bounces@lists.sourceforge.net>)
	id 1xhStn-0000000015h-2Tux;
	Sat, 26 Dec 2026 14:37:31 +0000
Received: from [172.30.29.66] (helo=mx.sourceforge.net)
 by sfs-ml-3.v29.lw.sourceforge.com with esmtps (TLS1.2) tls
 TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384 (Exim 4.100.1)
 (envelope-from <gerrit@openvpn.net>) id 1xhStk-0000000015Z-2mQa
 for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:37:28 +0000
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=sourceforge.net; s=x; h=Content-Type:Content-Transfer-Encoding:MIME-Version
 :Message-ID:Reply-To:Subject:References:In-Reply-To:List-Unsubscribe:List-Id:
 Cc:To:Date:From:Sender:Content-ID:Content-Description:Resent-Date:Resent-From
 :Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Help:
 List-Unsubscribe-Post:List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zNRbaeRpknL9ZbQqlM8kJ6bdlDWecl2XSKzGyD2UQMA=; b=BOnPc9ss2nshuWvDv+iU6Cpp4A
 dV+xyXs3yEb8b5VttXpoRgWMc4eTflH1amFLucW0jGT9ValBscTOZWFX8PB3U/m7zbr4Kg60tHyZI
 lcpuBgMWeTSj7AHWDFBVTzGPg+m2zCpfCpXskr4jzGftc8AaO61vg5zd5AH9GpAIHk9E=;
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=sf.net; s=x
 ;
 h=Content-Type:Content-Transfer-Encoding:MIME-Version:Message-ID:Reply-To:
 Subject:References:In-Reply-To:List-Unsubscribe:List-Id:Cc:To:Date:From:
 Sender:Content-ID:Content-Description:Resent-Date:Resent-From:Resent-Sender:
 Resent-To:Resent-Cc:Resent-Message-ID:List-Help:List-Unsubscribe-Post:
 List-Subscribe:List-Post:List-Owner:List-Archive;
 bh=zNRbaeRpknL9ZbQqlM8kJ6bdlDWecl2XSKzGyD2UQMA=; b=fbZdEFJBuFn42dxzuZhqHIoiEO
 /ycnXiZQgEL4Apv3s4Rx0LG0ScuTLrUxJqKPJk7XHYUAokjizSwxqPFMYmY8o2abO7hwLM42d6P5x
 vIEcrLWVMt4jZC203IxQcYPrgHL7fnA5xh7gMhCl6j32KBlWZ/HzWyGh1lpw94emAKNc=;
Received: from mail-wm1-f47.google.com ([209.85.128.47])
 by sfi-mx-2.v28.lw.sourceforge.com with esmtps
 (TLS1.2:ECDHE-RSA-AES128-GCM-SHA256:128) (Exim 4.100.1)
 id 1xhSti-0000000071M-3H3d for openvpn-devel@lists.sourceforge.net;
 Sat, 26 Dec 2026 14:37:27 +0000
Received: by mail-wm1-f47.google.com with SMTP id
 5b1f17b1804b1-4a1fbd52ab6so28538855e9.0
 for <openvpn-devel@lists.sourceforge.net>;
 Sat, 26 Dec 2026 06:37:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=openvpn.net; s=google; t=1798295840; x=1798900640; darn=lists.sourceforge.net;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=zNRbaeRpknL9ZbQqlM8kJ6bdlDWecl2XSKzGyD2UQMA=;
 b=G8IlJf+MBEiddBYBOUia/STS3rhCT+I17EsmhqlYe7fVcA4JjqURWaRT1T4qp4UJAS
 f0dw/0wn072uL+LXWixMtluGsdpCOgxaDBh76dHcIHd/72jt65zPhiONhphcRhd9RFng
 9IhjrzoSf4Gt4jJg8ai7Xcg1DsYeOG2LZReerr/OpKPR44XukfIflrqVPUFGyifJQt2W
 fTsy+65ZDtJtAwMoFNMqUKfuRCA6VYcxKlkj9kK7IxrjeWgj/7y8S7Lf/BvbXp5KqSZf
 eOutrj9vrEldM9G5toIuaorx5evMOJGdesSbutIPGCBs1kKmIDneU4IB9Z55MVQB41xK
 EEuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798295840; x=1798900640;
 h=content-type:user-agent:content-disposition
 :content-transfer-encoding:mime-version:message-id:reply-to:subject
 :thread-index:references:in-reply-to:list-unsubscribe:list-id
 :auto-submitted:cc:to:date:from:x-gm-gg:x-gm-message-state:from:to
 :cc:subject:date:message-id:reply-to:content-type;
 bh=zNRbaeRpknL9ZbQqlM8kJ6bdlDWecl2XSKzGyD2UQMA=;
 b=1jZebtfyl+XHiebp+L54Y7+QfUIJBmO79/9pxIUtJPABO69GvWmqamBfggpvlFh4ob
 u6y2cc3qaoOx73euifzmMKwU1lIbgPaLocCqnk//HF4zLomb/Q4mBVJFNdSfJuvImw/4
 xebIVjigZLq2+M1OcYHgTXXEnCowgKcTyWkRYD8Xn2FAUH8Evj30q+xVSQXnViSHVrRv
 ZY6L9bndiis4tyEI/Z6DNNU2v2mbKiFOuBChIHMr8UjBTxukW6s10WEJbASLmGWJPIfj
 sfL98YPiRf40Tp/r+9F+LWY3htqYW2TREFnaiIIOauTxfJzoSQhvypEtspbQMvQKUSi/
 byuQ==
X-Gm-Message-State: AB4q+uGJMxiWxFJPDs9BkkfJV3GOMbautldgd9JEp7zHHuDl9ul4pouj
 uydYnW0j5AcACKA6mlo/TzqSo7FsS2T2zRFFJU24TLo7xfJFrmjCN0OKIN9ai8mvknoAXDzBvP0
 b6Dyj4iKveaKv5/A+ctGIJFlLxz7XJUdwNb7i2Krjuqlvpg0qAVE40PhsFJBInGgTcP25
X-Gm-Gg: AZFdTZdEKeu2TfyeN0DXkK+/4DACBDSYLAkqNLEj9NUZDOlpoooz1OdjOECHzSlxkfx
 OGdGX9RhiKp/qejH+BpQQCbJ4znGAFOMQhuCiBmQm9OFiZjJeDRYClD1kjti+VNDCVnfBq/iyUm
 YBUzGgINWZNy9eT2VZNvzgdQxIXMzC+ekeIqnEKUp+9TzkGrBbCcRWBkxd0w0EX+Ppx2Qv0MHxZ
 CAbB4+DVNk4ZbR1ZRtTe25cohrpak8xPnbUcN4uA5rEjJpXyUCfOgMdP+YJRs9Nkdy2qRbbHHow
 dUSQ8olBJSibFu7fI/psDv1AcY/2EWkGRpOf/AwfDBB8a0qIo+e5vHBLPPHa84WD8m5MP7CyfPD
 6zl4cz/ymwimX554Ll8BsN75qCowDPTfDjYaTR0mnYOPLPb1uzXUa49VZPAcivFt1sVGdw28BXT
 bbMDxXcwL6qQJzbOiPbHctEtjFezsE7+cHMFTmVhMIDf1Zvy4sDdIQFCcvqPQ9akD32BJZwaDfY
 F5jiifP0D/5eMiO5X1tA8k3mpkl0i9d34YJ03OgNgzRaZeVLkelde9/QsMHV5/1qXw0mEi9CXlq
 0wKPALLBYg/pXPIch+ixkl5ymoUFghgLkAAffa7cGS0DFPCHnFpdYELJK0+gclpsenB4Ggza3T2
 TAtRiz0Dbs2zTeFsRCb/MSMoXpme4ZkeRgOFL2r2C/zONCdV+RVMJ0pn/77ZYFMwqjS0IyvDzLj
 1CnTGhAcyfmbEr5OpdFqXGEKUUZnChRnjub0UGwQ==
X-Received: by 2002:a05:600c:1989:b0:4bd:9efd:c3c0 with SMTP id
 5b1f17b1804b1-4bdcf80cfe1mr246336855e9.0.1798295839471; 
 Sat, 26 Dec 2026 06:37:19 -0800 (PST)
Received: from ip-10-18-1-162.eu-central-1.compute.internal
 (ec2-18-159-0-78.eu-central-1.compute.amazonaws.com. [18.159.0.78])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bdae4f71f3sm574592885e9.12.2026.12.26.06.37.19
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 06:37:19 -0800 (PST)
X-Google-Original-From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@ip-10-18-1-162.eu-central-1.compute.internal>
Date: Sat, 26 Dec 2026 14:37:18 +0000
To: Arne Schwabe <arne-openvpn@rfc2549.org>
Auto-Submitted: auto-generated
X-Gerrit-MessageType: newpatchset
X-Gerrit-PatchSet: 2
X-Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
X-Gerrit-Change-Number: 2493
X-Gerrit-Project: openvpn
X-Gerrit-ChangeURL: <https://gerrit.openvpn.net/c/openvpn/+/2493?usp=email>
X-Gerrit-Commit: f3648a66788bf69ad16beb38b11b434939f9d3a1
In-Reply-To: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
References: <gerrit.1798288143000.Iaa4d83de0a18a871c188fd717ddb8825f8fdd119@gerrit.openvpn.net>
Thread-Index: PGdlcnJpdC4xNzk4Mjg4MTQzMDAwLklhYTRkODNkZTBhMThhODcxYzE4OGZkNzE3ZGRiODgyNWY4ZmRkMTE5QGdlcnJpdC5vcGVudnBuLm5ldD4=
Message-ID: <7da91c6b3dd1baf4c0c13c8c863dcd3d1eb3e752-EmailReplacePatchSet-HTML@gerrit.openvpn.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Gerrit/3.14.5
X-Spam-Score: -0.2 (/)
X-Headers-End: 1xhSti-0000000071M-3H3d
Subject: [Openvpn-devel] [XS] Change in openvpn[master]: init: do not
 overflow the remote index with "remote SKIP n"
X-BeenThere: openvpn-devel@lists.sourceforge.net
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: <openvpn-devel.lists.sourceforge.net>
List-Archive: <http://sourceforge.net/mailarchive/forum.php?forum_name=openvpn-devel>
List-Post: <mailto:openvpn-devel@lists.sourceforge.net>
List-Help: <mailto:openvpn-devel-request@lists.sourceforge.net?subject=help>
List-Subscribe: <https://lists.sourceforge.net/lists/listinfo/openvpn-devel>, 
 <mailto:openvpn-devel-request@lists.sourceforge.net?subject=subscribe>
From: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?= via
 Openvpn-devel <openvpn-devel@lists.sourceforge.net>
Reply-To: camilomendoza.dev@outlook.com, arne-openvpn@rfc2549.org,
 openvpn-devel@lists.sourceforge.net
Cc: =?UTF-8?Q?Camilo_Andr=C3=A9s_Mendoza_Pava_=28Code_Review=29?=
 <gerrit@openvpn.net>, openvpn-devel <openvpn-devel@lists.sourceforge.net>
Content-Type: multipart/mixed; boundary="===============3548590624537043218=="
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	SPF_PASS,T_KAM_HTML_FONT_INVALID,WEIRD_PORT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============3548590624537043218==
Content-Transfer-Encoding: 8bit
Content-Disposition: inline
Content-Type: multipart/alternative; boundary="qUgJMKPHVos="; charset=UTF-8

--qUgJMKPHVos=
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Attention is currently required from: Arne Schwabe=2E

Hello Arne Schwabe, =


I'd like you to reexamine a change=2E Please visit

    https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2493?usp=3Demail

to look at the new patch set (#=
2)=2E


Change subject: init: do not overflow the remote index with "remote=
 SKIP n"
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=
=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E=2E

init=
: do not overflow the remote index with "remote SKIP n"

With four remotes,=
 "remote SKIP 2" and then "remote SKIP 2147483647" on
the management interf=
ace crash the client: the count is added to the
index of the current remote=
, the sum overflows, and the connection list
is read outside of its bounds=
=2E The documentation gives no upper limit
for the count=2E

Limit the coun=
t to INT_MAX minus the number of remotes, so that the sum
fits into an int=
=2E Smaller counts behave as before=2E

Tested with four remotes and Addres=
sSanitizer=2E "make check" gives the
same results with and without the chan=
ge=2E

Assisted-by: Claude Code:claude-opus-5-6
Change-Id: Iaa4d83de0a18a87=
1c188fd717ddb8825f8fdd119
Signed-off-by: Camilo Andr=C3=A9s Mendoza Pava <c=
amilomendoza=2Edev@outlook=2Ecom>
---
M src/openvpn/init=2Ec
1 file changed=
, 2 insertions(+), 1 deletion(-)


  git pull ssh://gerrit=2Eopenvpn=2Enet:=
29418/openvpn refs/changes/93/2493/2

diff --git a/src/openvpn/init=2Ec b/s=
rc/openvpn/init=2Ec
index a393ccb=2E=2E41f668b 100644
--- a/src/openvpn/ini=
t=2Ec
+++ b/src/openvpn/init=2Ec
@@ -556,7 +556,8 @@
                  */
 =
                if (c->options=2Ece_advance_count > 0)
                 {
-=
                    advance_count =3D c->options=2Ece_advance_count;
+     =
               /* do not overflow l->current below */
+                    =
advance_count =3D min_int(c->options=2Ece_advance_count, INT_MAX - l->len);=

                 }
 
                 /*

-- 
To view, visit https://gerri=
t=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail
To unsubscribe, or for help =
writing mail filters, visit https://gerrit=2Eopenvpn=2Enet/settings?usp=3De=
mail

Gerrit-MessageType: newpatchset
Gerrit-Project: openvpn
Gerrit-Branch=
: master
Gerrit-Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119
Gerrit=
-Change-Number: 2493
Gerrit-PatchSet: 2
Gerrit-Owner: Camilo Andr=C3=A9s Me=
ndoza Pava <camilomendoza=2Edev@outlook=2Ecom>
Gerrit-Reviewer: Arne Schwab=
e <arne-openvpn@rfc2549=2Eorg>
Gerrit-CC: openvpn-devel <openvpn-devel@list=
s=2Esourceforge=2Enet>
Gerrit-Attention: Arne Schwabe <arne-openvpn@rfc2549=
=2Eorg>

--qUgJMKPHVos=
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<!DOCTYPE html><html><head><style></style></head><body><p> Attention is cur=
rently required from: Arne Schwabe=2E </p>
<p>Camilo Andr=C3=A9s Mendoza Pa=
va <strong>uploaded patch set #2</strong> to this change=2E</p><p><a href=
=3D"https://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail">View Chang=
e</a></p><pre class=3D"blocks" style=3D"font-family: monospace,monospace; w=
hite-space: pre-wrap;">init: do not overflow the remote index with &quot;re=
mote SKIP n&quot;<br><br>With four remotes, &quot;remote SKIP 2&quot; and t=
hen &quot;remote SKIP 2147483647&quot; on<br>the management interface crash=
 the client: the count is added to the<br>index of the current remote, the =
sum overflows, and the connection list<br>is read outside of its bounds=2E =
The documentation gives no upper limit<br>for the count=2E<br><br>Limit the=
 count to INT_MAX minus the number of remotes, so that the sum<br>fits into=
 an int=2E Smaller counts behave as before=2E<br><br>Tested with four remot=
es and AddressSanitizer=2E &quot;make check&quot; gives the<br>same results=
 with and without the change=2E<br><br>Assisted-by: Claude Code:claude-opus=
-5-6<br>Change-Id: Iaa4d83de0a18a871c188fd717ddb8825f8fdd119<br>Signed-off-=
by: Camilo Andr=C3=A9s Mendoza Pava &lt;camilomendoza=2Edev@outlook=2Ecom&g=
t;<br>---<br>M src/openvpn/init=2Ec<br>1 file changed, 2 insertions(+), 1 d=
eletion(-)<br><br></pre><pre class=3D"blocks" style=3D"font-family: monospa=
ce,monospace; white-space: pre-wrap;">git pull ssh://gerrit=2Eopenvpn=2Enet=
:29418/openvpn refs/changes/93/2493/2</pre><pre style=3D"font-family: monos=
pace,monospace; white-space: pre-wrap;"><span>diff --git a/src/openvpn/init=
=2Ec b/src/openvpn/init=2Ec</span><br><span>index a393ccb=2E=2E41f668b 1006=
44</span><br><span>--- a/src/openvpn/init=2Ec</span><br><span>+++ b/src/ope=
nvpn/init=2Ec</span><br><span>@@ -556,7 +556,8 @@</span><br><span>         =
         */</span><br><span>                 if (c-&gt;options=2Ece_advance=
_count &gt; 0)</span><br><span>                 {</span><br><span style=3D"=
color: hsl(0, 100%, 40%);">-                    advance_count =3D c-&gt;opt=
ions=2Ece_advance_count;</span><br><span style=3D"color: hsl(120, 100%, 40%=
);">+                    /* do not overflow l-&gt;current below */</span><b=
r><span style=3D"color: hsl(120, 100%, 40%);">+                    advance_=
count =3D min_int(c-&gt;options=2Ece_advance_count, INT_MAX - l-&gt;len);</=
span><br><span>                 }</span><br><span> </span><br><span>       =
          /*</span><br></pre><p>To view, visit <a href=3D"https://gerrit=2E=
openvpn=2Enet/c/openvpn/+/2493?usp=3Demail">change 2493</a>=2E To unsubscri=
be, or for help writing mail filters, visit <a href=3D"https://gerrit=2Eope=
nvpn=2Enet/settings?usp=3Demail">settings</a>=2E</p><div itemscope itemtype=
=3D"http://schema=2Eorg/EmailMessage"><div itemscope itemprop=3D"action" it=
emtype=3D"http://schema=2Eorg/ViewAction"><link itemprop=3D"url" href=3D"ht=
tps://gerrit=2Eopenvpn=2Enet/c/openvpn/+/2493?usp=3Demail"/><meta itemprop=
=3D"name" content=3D"View Change"/></div></div>

<div style=3D"display:none=
"> Gerrit-MessageType: newpatchset </div>
<div style=3D"display:none"> Gerr=
it-Project: openvpn </div>
<div style=3D"display:none"> Gerrit-Branch: mast=
er </div>
<div style=3D"display:none"> Gerrit-Change-Id: Iaa4d83de0a18a871c=
188fd717ddb8825f8fdd119 </div>
<div style=3D"display:none"> Gerrit-Change-N=
umber: 2493 </div>
<div style=3D"display:none"> Gerrit-PatchSet: 2 </div>
<=
div style=3D"display:none"> Gerrit-Owner: Camilo Andr=C3=A9s Mendoza Pava &=
lt;camilomendoza=2Edev@outlook=2Ecom&gt; </div>
<div style=3D"display:none"=
> Gerrit-Reviewer: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>
<=
div style=3D"display:none"> Gerrit-CC: openvpn-devel &lt;openvpn-devel@list=
s=2Esourceforge=2Enet&gt; </div>
<div style=3D"display:none"> Gerrit-Attent=
ion: Arne Schwabe &lt;arne-openvpn@rfc2549=2Eorg&gt; </div>

</body></html>
--qUgJMKPHVos=--


--===============3548590624537043218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline


--===============3548590624537043218==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Content-Disposition: inline

_______________________________________________
Openvpn-devel mailing list
Openvpn-devel@lists.sourceforge.net
https://lists.sourceforge.net/lists/listinfo/openvpn-devel

--===============3548590624537043218==--

